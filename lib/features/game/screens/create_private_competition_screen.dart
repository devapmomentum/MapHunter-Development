import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:latlong2/latlong.dart' as latlng;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/services/app_config_service.dart';
import '../../auth/providers/player_provider.dart';
import '../models/clue.dart';
import '../models/event.dart';
import '../providers/event_provider.dart';
import '../../admin/services/event_domain_service.dart';
import '../../admin/widgets/shared/location_picker_widget.dart';
import '../../mall/services/store_service.dart';
import '../../layouts/screens/home_screen.dart';

/// Vista DEDICADA para que un usuario cree una competencia privada (Modo Local).
/// Es independiente de la pantalla de creación del panel admin: flujo y PIN
/// propios, sin mezclar lógica administrativa (cuotas, pot, sponsors, etc.).
///
/// Estética de juego (no admin): fondo día/noche (`PlayerProvider.isDarkMode`),
/// contenedores translúcidos (glass) y tipografía Orbitron.
class CreatePrivateCompetitionScreen extends StatefulWidget {
  /// Si se pasa [editEvent], la pantalla funciona en MODO EDICIÓN sobre esa
  /// competencia (que debe seguir 'pending', sin comenzar): precarga los
  /// campos, NO regenera el PIN ni reinscribe, y guarda con updateEvent +
  /// reemplazo de pistas. [editClues] son las pistas actuales (para precargar
  /// el modo presencial). En modo creación ambos son null.
  final GameEvent? editEvent;
  final List<Clue>? editClues;

  const CreatePrivateCompetitionScreen({
    super.key,
    this.editEvent,
    this.editClues,
  });

  @override
  State<CreatePrivateCompetitionScreen> createState() =>
      _CreatePrivateCompetitionScreenState();
}

class _CreatePrivateCompetitionScreenState
    extends State<CreatePrivateCompetitionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _type = 'online'; // 'online' | 'on_site'

  /// Modo de tienda para competencias PRESENCIALES: 'online' | 'presencial'.
  /// - 'online'     => los jugadores compran poderes directo en la app.
  /// - 'presencial' => deben escanear el QR de tienda (incluido en el PDF).
  /// Las competencias online siempre usan tienda online.
  String _storeMode = 'online';

  int _maxParticipants = 10;
  int _numberOfClues = 3;
  int _maxCluesAllowed = 20;

  /// Cantidad de ganadores (podio) que define el CREADOR.
  /// Rango: 1..3, y SIEMPRE menor que el nº de participantes (debe haber al
  /// menos un perdedor). El máximo efectivo es min(3, maxParticipants - 1).
  int _configuredWinners = 1;

  /// Tope dinámico de ganadores: nunca más que (participantes - 1) ni más de 3.
  int get _maxWinners =>
      (_maxParticipants - 1).clamp(1, 3);

  latlng.LatLng? _location;
  String? _locationName;

  /// Minijuegos NO disponibles en el modo local: su contenido (palabra u
  /// opciones) se sirve desde la BD y no carga en competencias privadas, así
  /// que se excluyen del pool aunque la config remota los devuelva.
  static const Set<String> _blockedInPrivate = {
    'hangman',
    'emojiMovie',
    'chronologicalOrder',
    'capitalCities',
  };

  /// Pool FIJO de minijuegos permitidos en el modo privado (definido por
  /// configuración remota). El resto de `PuzzleType` se muestra bloqueado 🔒.
  final Set<String> _permittedPool = {
    'slidingPuzzle',
    'ticTacToe',
  };

  /// Subconjunto del pool que el usuario decide incluir en su competencia
  /// (modo ONLINE: se ciclan automáticamente entre las pistas).
  final Set<String> _allowedMinigames = {
    'slidingPuzzle',
    'ticTacToe',
  };

  /// Si es true (solo modo ONLINE), cada pista recibe un minijuego elegido al
  /// azar entre los seleccionados, en vez de ciclarlos en orden fijo.
  bool _randomMinigames = false;

  final Random _rand = Random();

  /// Modo PRESENCIAL: una pista por cada minijuego, con su texto de pista y el
  /// minijuego elegido. El creador las agrega/quita y ordena manualmente.
  final List<_ClueDraft> _clueDrafts = [];

  bool _loadingConfig = true;
  bool _submitting = false;

  static const Color _accent = AppTheme.lGoldAction;

  /// ¿La pantalla está editando una competencia existente?
  bool get _isEditing => widget.editEvent != null;

  @override
  void initState() {
    super.initState();
    _loadConfig();
  }

  Future<void> _loadConfig() async {
    try {
      final cfg = AppConfigService(supabaseClient: Supabase.instance.client);
      final maxClues = await cfg.getMaxCluesAllowed();
      final defaults = await cfg.getDefaultAllowedMinigames();
      if (!mounted) return;
      setState(() {
        _maxCluesAllowed = maxClues;
        if (_numberOfClues > maxClues) _numberOfClues = maxClues;
        if (defaults.isNotEmpty) {
          final allowed =
              defaults.where((d) => !_blockedInPrivate.contains(d));
          _permittedPool
            ..clear()
            ..addAll(allowed);
          _allowedMinigames
            ..clear()
            ..addAll(allowed);
        }
        // Defensa: nunca dejar un minijuego bloqueado en el pool/selección.
        _permittedPool.removeWhere(_blockedInPrivate.contains);
        _allowedMinigames.removeWhere(_blockedInPrivate.contains);
        _ensureClueDrafts(3);
        if (_isEditing) _applyEditPrefill();
        _enforceSelectionCap();
        _loadingConfig = false;
      });
    } catch (_) {
      if (mounted) {
        setState(() {
          _ensureClueDrafts(3);
          if (_isEditing) _applyEditPrefill();
          _enforceSelectionCap();
          _loadingConfig = false;
        });
      }
    }
  }

  /// Precarga el formulario con los datos de la competencia a editar.
  /// Debe llamarse DESPUÉS de fijar el pool/minijuegos por defecto.
  void _applyEditPrefill() {
    final e = widget.editEvent!;
    _titleController.text = e.title;
    _descriptionController.text = e.description;
    _type = e.type == 'online' ? 'online' : 'on_site';
    _storeMode = e.storeMode == 'presencial' ? 'presencial' : 'online';
    _maxParticipants = e.maxParticipants.clamp(2, 100);
    // Ganadores dentro del tope dinámico (depende de _maxParticipants ya fijado).
    _configuredWinners = e.configuredWinners.clamp(1, _maxWinners);
    _numberOfClues =
        (e.selectedCluesCount ?? _numberOfClues).clamp(1, _maxCluesAllowed);

    // Minijuegos elegidos por el creador (intersección con el pool permitido).
    final allowed = e.allowedMinigames.where(_permittedPool.contains).toSet();
    if (allowed.isNotEmpty) {
      _allowedMinigames
        ..clear()
        ..addAll(allowed);
    }

    // Ubicación (solo presencial, si hay coordenadas válidas).
    if (_type == 'on_site' && (e.latitude != 0.0 || e.longitude != 0.0)) {
      _location = latlng.LatLng(e.latitude, e.longitude);
      _locationName = e.locationName;
    }

    // Pistas presenciales: reconstruir los borradores desde las pistas reales.
    final editClues = widget.editClues;
    if (_type == 'on_site' && editClues != null && editClues.isNotEmpty) {
      for (final d in _clueDrafts) {
        d.dispose();
      }
      _clueDrafts.clear();
      final sorted = [...editClues]
        ..sort((a, b) => a.sequenceIndex.compareTo(b.sequenceIndex));
      for (final c in sorted) {
        final pt = c.puzzleType.dbValue;
        _clueDrafts.add(_ClueDraft(
          puzzleType: _permittedPool.contains(pt) ? pt : _defaultPuzzleType,
          hintText: c.hint,
        ));
      }
    }
  }

  /// Minijuego por defecto para una pista nueva (primero del pool permitido).
  String get _defaultPuzzleType =>
      _permittedPool.isNotEmpty ? _permittedPool.first : 'slidingPuzzle';

  /// Garantiza que existan al menos [count] borradores de pista (presencial).
  void _ensureClueDrafts(int count) {
    final pool = _permittedPool.toList();
    while (_clueDrafts.length < count) {
      final i = _clueDrafts.length;
      _clueDrafts.add(_ClueDraft(
        puzzleType: pool.isEmpty ? 'slidingPuzzle' : pool[i % pool.length],
      ));
    }
  }

  void _addClueDraft() {
    setState(() {
      _clueDrafts.add(_ClueDraft(puzzleType: _defaultPuzzleType));
    });
  }

  void _removeClueDraft(int index) {
    setState(() {
      _clueDrafts.removeAt(index).dispose();
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    for (final d in _clueDrafts) {
      d.dispose();
    }
    super.dispose();
  }

  /// Tope de minijuegos seleccionables en modo FIJO (no aleatorio): no puede
  /// haber más minijuegos elegidos que pistas, porque cada pista recibe uno en
  /// orden. En modo aleatorio no hay tope (se elige el pool libremente).
  int get _minigameSelectionCap => _numberOfClues;

  /// Recorta la selección al tope cuando aplica (modo fijo). Conserva los
  /// primeros en el orden del pool para que sea determinista.
  void _enforceSelectionCap() {
    if (_randomMinigames) return;
    if (_allowedMinigames.length <= _minigameSelectionCap) return;
    final kept = _permittedPool
        .where(_allowedMinigames.contains)
        .take(_minigameSelectionCap)
        .toSet();
    _allowedMinigames
      ..clear()
      ..addAll(kept);
  }

  /// Cambia el modo aleatorio.
  /// - Al ENCENDERLO: desmarca los fijos (la selección manual ya no aplica) —
  ///   el azar usa TODOS los minijuegos disponibles del pool.
  /// - Al APAGARLO: recorta la selección al tope (modo fijo).
  void _setRandomMinigames(bool value) {
    setState(() {
      _randomMinigames = value;
      if (value) {
        _allowedMinigames.clear();
      } else {
        _enforceSelectionCap();
      }
    });
  }

  void _toggleMinigame(String dbValue) {
    // Solo se pueden alternar los minijuegos del pool permitido.
    if (!_permittedPool.contains(dbValue)) return;

    final alreadySelected = _allowedMinigames.contains(dbValue);

    // Modo fijo: no dejar seleccionar más minijuegos que pistas.
    if (!alreadySelected &&
        !_randomMinigames &&
        _allowedMinigames.length >= _minigameSelectionCap) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!
              .lcMinigamesCapReached(_minigameSelectionCap)),
          backgroundColor: AppTheme.warningOrange,
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() {
      if (alreadySelected) {
        _allowedMinigames.remove(dbValue);
      } else {
        _allowedMinigames.add(dbValue);
      }
    });
  }

  String? _validate() {
    final l10n = AppLocalizations.of(context)!;
    if (_titleController.text.trim().isEmpty) {
      return l10n.lcValidateTitleRequired;
    }
    if (_configuredWinners < 1 || _configuredWinners > 3) {
      return l10n.lcValidateWinnersRange;
    }
    if (_configuredWinners >= _maxParticipants) {
      return l10n.lcValidateWinnersVsParticipants(
          _configuredWinners, _maxParticipants);
    }
    if (_type == 'on_site') {
      if (_location == null) {
        return l10n.lcValidateLocationRequired;
      }
      if (_clueDrafts.isEmpty) {
        return l10n.lcValidateAddOneClue;
      }
      for (int i = 0; i < _clueDrafts.length; i++) {
        if (_clueDrafts[i].hint.text.trim().isEmpty) {
          return l10n.lcValidateWriteClueForMinigame(i + 1);
        }
      }
    } else {
      // En aleatorio no se selecciona nada: el azar usa todo el pool.
      if (!_randomMinigames && _allowedMinigames.isEmpty) {
        return l10n.lcValidateSelectMinigame;
      }
      if (_numberOfClues < 1) return l10n.lcValidateAtLeastOneClue;
    }
    return null;
  }

  /// Cantidad de pistas según el modo (online: stepper; presencial: lista).
  int get _effectiveClueCount =>
      _type == 'on_site' ? _clueDrafts.length : _numberOfClues;

  /// Minijuegos habilitados según el modo (para el guard de la BD).
  /// En online aleatorio se habilita TODO el pool disponible (el azar puede
  /// asignar cualquiera); en online fijo, solo los seleccionados.
  List<String> get _effectiveAllowedMinigames {
    if (_type == 'on_site') {
      return _clueDrafts.map((d) => d.puzzleType).toSet().toList();
    }
    return _randomMinigames
        ? _permittedPool.toList()
        : _allowedMinigames.toList();
  }

  /// Construye las pistas para guardar.
  /// - Online: cicla los minijuegos permitidos entre N pistas.
  /// - Presencial: una pista por cada borrador, con el texto y minijuego que el
  ///   creador definió manualmente.
  List<Map<String, dynamic>> _buildClues() {
    final List<Map<String, dynamic>> clues = [];

    if (_type == 'on_site') {
      for (int i = 0; i < _clueDrafts.length; i++) {
        final draft = _clueDrafts[i];
        final pt = PuzzleType.values.firstWhere(
          (e) => e.dbValue == draft.puzzleType,
          orElse: () => PuzzleType.slidingPuzzle,
        );
        clues.add({
          'title': 'Pista ${i + 1}',
          'hint': draft.hint.text.trim(),
          'type': 'minigame',
          'latitude': _location?.latitude,
          'longitude': _location?.longitude,
          'puzzle_type': pt.dbValue,
          'riddle_question': pt.defaultQuestion,
          'riddle_answer': pt.isAutoValidation ? 'WIN' : '',
          'xp_reward': 50,
        });
      }
      return clues;
    }

    // Aleatorio: usa TODO el pool disponible. Fijo: solo los seleccionados.
    final allowed =
        (_randomMinigames ? _permittedPool : _allowedMinigames).toList();
    for (int i = 0; i < _numberOfClues; i++) {
      // Aleatorio: minijuego al azar de todo el pool. Fijo: se ciclan en orden
      // para repartirlos de forma equilibrada entre las pistas.
      final dbValue = _randomMinigames
          ? allowed[_rand.nextInt(allowed.length)]
          : allowed[i % allowed.length];
      final pt = PuzzleType.values.firstWhere(
        (e) => e.dbValue == dbValue,
        orElse: () => PuzzleType.slidingPuzzle,
      );
      clues.add({
        'title': 'Minijuego ${i + 1}',
        'hint': '',
        'type': 'minigame',
        'latitude': _location?.latitude,
        'longitude': _location?.longitude,
        'puzzle_type': pt.dbValue,
        'riddle_question': pt.defaultQuestion,
        'riddle_answer': pt.isAutoValidation ? 'WIN' : '',
        'xp_reward': 50,
      });
    }
    return clues;
  }

  Future<void> _submit() async {
    final error = _validate();
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error), backgroundColor: AppTheme.dangerRed),
      );
      return;
    }

    setState(() => _submitting = true);
    final eventProvider = context.read<EventProvider>();
    final l10n = AppLocalizations.of(context)!;

    try {
      final isOnline = _type == 'online';
      // Las competencias online siempre usan tienda online; en presencial lo
      // decide el creador.
      final String storeMode = isOnline ? 'online' : _storeMode;

      // ── MODO EDICIÓN ─────────────────────────────────────────────────────
      // Conserva id/pin/creador/estado: solo actualiza la configuración y
      // reemplaza las pistas. No reinscribe ni navega al juego.
      if (_isEditing) {
        final original = widget.editEvent!;
        final updated = original.copyWith(
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
          locationName: isOnline ? 'Online' : (_locationName ?? 'Ubicación'),
          latitude: isOnline ? 0.0 : _location?.latitude,
          longitude: isOnline ? 0.0 : _location?.longitude,
          maxParticipants: _maxParticipants,
          configuredWinners: _configuredWinners,
          type: _type,
          selectedCluesCount: _effectiveClueCount,
          allowedMinigames: _effectiveAllowedMinigames,
          storeMode: storeMode,
        );
        await eventProvider.updateEvent(updated, null);
        await eventProvider.replaceEventClues(original.id, _buildClues());

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.lcChangesSaved),
            backgroundColor: AppTheme.successGreen,
          ),
        );
        Navigator.of(context).pop(true);
        return;
      }

      final event = EventDomainService.createConfiguredEvent(
        id: const Uuid().v4(),
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        locationName: isOnline ? 'Online' : (_locationName ?? 'Ubicación'),
        latitude: _location?.latitude,
        longitude: _location?.longitude,
        date: DateTime.now(),
        clue: 'Competencia privada',
        maxParticipants: _maxParticipants,
        pin: '', // se auto-genera (alfanumérico único) en el domain service
        eventType: _type,
        imageFileName: '',
        entryFee: 0, // los torneos privados son gratuitos (sin economía global)
        configuredWinners: _configuredWinners,
        isPrivate: true,
        selectedCluesCount: _effectiveClueCount,
        allowedMinigames: _effectiveAllowedMinigames,
        storeMode: storeMode,
      );

      final createdId = await eventProvider.createEvent(event, null);
      if (createdId == null) {
        throw Exception(l10n.lcErrorCouldNotCreate);
      }

      await eventProvider.createCluesBatch(createdId, _buildClues());

      // Tienda de poderes: se crea la tienda oficial con los precios globales
      // del juego (NO modificables). Existe tanto para tienda online como
      // presencial; el modo solo cambia cómo se entra (directo vs escanear QR).
      try {
        final store = EventDomainService.createDefaultOnlineStore(createdId);
        await StoreService(Supabase.instance.client).createStore(store, null);
      } catch (e) {
        debugPrint('No se pudo crear la tienda de la competencia privada: $e');
      }

      // El creador entra directo a la sala unificada (una sola pantalla):
      // se auto-inscribe como participante y cae en EventWaitingScreen (vía
      // HomeScreen), donde verá el QR de acceso, los participantes, podrá
      // descargar los QRs de pista e iniciar la competencia. Si sale, la
      // competencia queda "por comenzar" en "Mis competencias".
      await eventProvider.joinPrivateEvent(createdId);

      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => HomeScreen(eventId: createdId),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(_isEditing
                ? AppLocalizations.of(context)!.lcErrorSaving(e.toString())
                : AppLocalizations.of(context)!.lcErrorCreating(e.toString())),
            backgroundColor: AppTheme.dangerRed),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    final isDarkMode = Provider.of<PlayerProvider>(context).isDarkMode;
    final bgImage = isDarkMode
        ? 'assets/images/fotogrupalnoche.png' // 🌙 Noche
        : 'assets/images/personajesgrupal.png'; // ☀️ Día

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(bgImage, fit: BoxFit.cover, alignment: Alignment.center),
          Container(color: Colors.black.withValues(alpha: 0.6)),
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: EdgeInsets.only(top: topPadding > 0 ? 0 : 8),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back,
                            color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      Expanded(
                        child: Text(
                          _isEditing
                              ? AppLocalizations.of(context)!.lcEditCompetitionTitle
                              : AppLocalizations.of(context)!.lcCreateCompetitionTitle,
                          style: const TextStyle(
                            fontFamily: 'Orbitron',
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: _accent,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
                Expanded(
                  child: _loadingConfig
                      ? const Center(
                          child: CircularProgressIndicator(color: _accent))
                      : Form(
                          key: _formKey,
                          child: ListView(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                            children: [
                              _glassCard(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    _styledField(
                                      controller: _titleController,
                                      label: AppLocalizations.of(context)!.lcTitleFieldLabel,
                                      icon: Icons.emoji_events_outlined,
                                    ),
                                    const SizedBox(height: 14),
                                    _styledField(
                                      controller: _descriptionController,
                                      label: AppLocalizations.of(context)!.lcDescriptionFieldLabel,
                                      icon: Icons.notes,
                                      maxLines: 2,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),

                              // Tipo (compacto: solo el selector)
                              _glassCard(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    _sectionLabel(AppLocalizations.of(context)!.lcSectionCompetitionType),
                                    const SizedBox(height: 12),
                                    _typeSelector(),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),

                              // Ubicación (solo presencial), en su propia tarjeta
                              if (_type == 'on_site') ...[
                                _glassCard(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _sectionLabel(AppLocalizations.of(context)!.lcSectionLocation),
                                      const SizedBox(height: 8),
                                      ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(14),
                                        child: SizedBox(
                                          height: 240,
                                          child: LocationPickerWidget(
                                            initialPosition: _location,
                                            onLocationSelected:
                                                (pos, address) {
                                              setState(() {
                                                _location = pos;
                                                _locationName = address;
                                              });
                                            },
                                          ),
                                        ),
                                      ),
                                      if (_location != null)
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 8),
                                          child: Text(
                                            _locationName ??
                                                '${_location!.latitude.toStringAsFixed(5)}, ${_location!.longitude.toStringAsFixed(5)}',
                                            style: const TextStyle(
                                                fontSize: 12,
                                                color: Colors.white60),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 14),
                              ],

                              // Tienda de poderes (solo presencial: en online
                              // siempre es tienda online).
                              if (_type == 'on_site') ...[
                                _glassCard(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _sectionLabel(AppLocalizations.of(context)!.lcSectionPowerStore),
                                      const SizedBox(height: 6),
                                      Text(
                                        AppLocalizations.of(context)!.lcPowerStoreDescription,
                                        style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.white60,
                                            height: 1.4),
                                      ),
                                      const SizedBox(height: 14),
                                      _storeModeSelector(),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 14),
                              ],

                              // Cantidades
                              _glassCard(
                                child: Column(
                                  children: [
                                    _buildStepper(
                                      label: AppLocalizations.of(context)!.lcStepperMaxParticipants,
                                      value: _maxParticipants,
                                      min: 2,
                                      max: 100,
                                      onChanged: (v) => setState(() {
                                        _maxParticipants = v;
                                        // Mantener ganadores < participantes
                                        // (al menos un perdedor) y <= 3.
                                        if (_configuredWinners > _maxWinners) {
                                          _configuredWinners = _maxWinners;
                                        }
                                      }),
                                    ),
                                    const Divider(
                                        height: 20, color: Colors.white12),
                                    _buildStepper(
                                      label: AppLocalizations.of(context)!.lcStepperWinnersCount,
                                      value: _configuredWinners,
                                      min: 1,
                                      max: _maxWinners,
                                      onChanged: (v) => setState(
                                          () => _configuredWinners = v),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          AppLocalizations.of(context)!.lcWinnersHint,
                                          style: const TextStyle(
                                              fontSize: 11,
                                              color: Colors.white54,
                                              height: 1.3),
                                        ),
                                      ),
                                    ),
                                    // El número de pistas en presencial se
                                    // controla agregando/quitando pistas abajo.
                                    if (_type != 'on_site') ...[
                                      const Divider(
                                          height: 20, color: Colors.white12),
                                      _buildStepper(
                                        label: AppLocalizations.of(context)!
                                            .lcStepperNumberOfClues(_maxCluesAllowed),
                                        value: _numberOfClues,
                                        min: 1,
                                        max: _maxCluesAllowed,
                                        onChanged: (v) => setState(() {
                                          _numberOfClues = v;
                                          // Si baja el nº de pistas, recorta la
                                          // selección al nuevo tope (modo fijo).
                                          _enforceSelectionCap();
                                        }),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),

                              // Minijuegos / Pistas
                              if (_type == 'on_site')
                                _clueDraftsCard()
                              else
                                _glassCard(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _sectionLabel(AppLocalizations.of(context)!.lcSectionMinigames),
                                      const SizedBox(height: 4),
                                      Text(
                                        AppLocalizations.of(context)!.lcMinigamesDescription,
                                        style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.white60,
                                            height: 1.4),
                                      ),
                                      const SizedBox(height: 14),
                                      _randomMinigamesToggle(),
                                      if (_randomMinigames) ...[
                                        const SizedBox(height: 12),
                                        _randomAllNote(),
                                      ] else ...[
                                        const SizedBox(height: 10),
                                        Text(
                                          AppLocalizations.of(context)!
                                              .lcMinigamesSelectedCount(
                                                  _allowedMinigames.length,
                                                  _numberOfClues),
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: _allowedMinigames.length >=
                                                    _numberOfClues
                                                ? _accent
                                                : Colors.white70,
                                          ),
                                        ),
                                        const SizedBox(height: 14),
                                        _minigamesGrid(),
                                      ],
                                    ],
                                  ),
                                ),
                              const SizedBox(height: 24),

                              _submitButton(),
                            ],
                          ),
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Widgets de estética de juego (glass)
  // ---------------------------------------------------------------------------

  Widget _glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF0D0D0F).withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _accent.withValues(alpha: 0.25), width: 1.2),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontFamily: 'Orbitron',
        fontSize: 13,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        letterSpacing: 0.8,
      ),
    );
  }

  Widget _styledField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        prefixIcon: Icon(icon, color: _accent),
        filled: true,
        fillColor: Colors.black.withValues(alpha: 0.25),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.2)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _accent, width: 1.6),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Editor de pistas (modo presencial)
  // ---------------------------------------------------------------------------

  String _miniLabel(String dbValue) {
    final pt = PuzzleType.values.firstWhere(
      (e) => e.dbValue == dbValue,
      orElse: () => PuzzleType.slidingPuzzle,
    );
    return pt.label;
  }

  Widget _clueDraftsCard() {
    final bool canAdd = _clueDrafts.length < _maxCluesAllowed;
    return _glassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionLabel(AppLocalizations.of(context)!.lcSectionClues),
          const SizedBox(height: 4),
          Text(
            AppLocalizations.of(context)!.lcCluesDescription,
            style: const TextStyle(
                fontSize: 12, color: Colors.white60, height: 1.4),
          ),
          const SizedBox(height: 14),
          for (int i = 0; i < _clueDrafts.length; i++) ...[
            _clueDraftTile(i),
            const SizedBox(height: 12),
          ],
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: canAdd ? _addClueDraft : null,
              icon: const Icon(Icons.add, size: 18),
              label: Text(
                canAdd
                    ? AppLocalizations.of(context)!.lcAddClueButton
                    : AppLocalizations.of(context)!.lcMaxCluesButton(_maxCluesAllowed),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: _accent,
                side: BorderSide(color: _accent.withValues(alpha: 0.6)),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _clueDraftTile(int index) {
    final draft = _clueDrafts[index];
    final pool = _permittedPool.toList();
    // El minijuego del borrador debe existir en el pool; si no, usa el primero.
    final String currentValue =
        pool.contains(draft.puzzleType) ? draft.puzzleType : pool.first;

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 24,
                height: 24,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _accent.withValues(alpha: 0.18),
                  shape: BoxShape.circle,
                  border: Border.all(color: _accent.withValues(alpha: 0.5)),
                ),
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                      color: _accent,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.lcClueTileLabel,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600),
                ),
              ),
              if (_clueDrafts.length > 1)
                IconButton(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(Icons.delete_outline,
                      color: Colors.white54, size: 20),
                  tooltip: AppLocalizations.of(context)!.lcRemoveClueTooltip,
                  onPressed: () => _removeClueDraft(index),
                ),
            ],
          ),
          const SizedBox(height: 10),
          // Selector de minijuego
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: currentValue,
                isExpanded: true,
                dropdownColor: const Color(0xFF1A1A1D),
                iconEnabledColor: _accent,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                items: [
                  for (final db in pool)
                    DropdownMenuItem(
                      value: db,
                      child: Row(
                        children: [
                          const Icon(Icons.videogame_asset_outlined,
                              size: 16, color: Colors.white60),
                          const SizedBox(width: 8),
                          Text(_miniLabel(db)),
                        ],
                      ),
                    ),
                ],
                onChanged: (v) {
                  if (v == null) return;
                  setState(() => draft.puzzleType = v);
                },
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Texto de la pista
          TextFormField(
            controller: draft.hint,
            style: const TextStyle(color: Colors.white),
            minLines: 1,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context)!.lcClueForPlayersLabel,
              labelStyle: const TextStyle(color: Colors.white70),
              prefixIcon:
                  const Icon(Icons.lightbulb_outline, color: _accent),
              filled: true,
              fillColor: Colors.black.withValues(alpha: 0.25),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:
                    BorderSide(color: Colors.white.withValues(alpha: 0.2)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: _accent, width: 1.6),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _typeSelector() {
    Widget option(String value, String label, IconData icon) {
      final selected = _type == value;
      return Expanded(
        child: GestureDetector(
          onTap: () => setState(() => _type = value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: selected
                  ? _accent.withValues(alpha: 0.18)
                  : Colors.white.withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: selected
                    ? _accent
                    : Colors.white.withValues(alpha: 0.15),
                width: selected ? 1.6 : 1,
              ),
            ),
            child: Column(
              children: [
                Icon(icon,
                    color: selected ? _accent : Colors.white60, size: 22),
                const SizedBox(height: 6),
                Text(
                  label,
                  style: TextStyle(
                    color: selected ? _accent : Colors.white70,
                    fontWeight:
                        selected ? FontWeight.bold : FontWeight.normal,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        option('online', AppLocalizations.of(context)!.lcTypeOnline, Icons.public),
        const SizedBox(width: 12),
        option('on_site', AppLocalizations.of(context)!.lcTypeOnSite, Icons.map),
      ],
    );
  }

  Widget _storeModeSelector() {
    // Opciones apiladas a ancho completo: evita el desbordamiento horizontal en
    // pantallas angostas (donde el layout en dos columnas chocaba con el form).
    Widget option(String value, String label, IconData icon, String hint) {
      final selected = _storeMode == value;
      return GestureDetector(
        onTap: () => setState(() => _storeMode = value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          decoration: BoxDecoration(
            color: selected
                ? _accent.withValues(alpha: 0.18)
                : Colors.white.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? _accent : Colors.white.withValues(alpha: 0.15),
              width: selected ? 1.6 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(icon,
                  color: selected ? _accent : Colors.white60, size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        color: selected ? _accent : Colors.white70,
                        fontWeight:
                            selected ? FontWeight.bold : FontWeight.normal,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hint,
                      style: const TextStyle(
                          color: Colors.white54, fontSize: 11, height: 1.3),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off,
                color: selected ? _accent : Colors.white38,
                size: 20,
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        option('online', AppLocalizations.of(context)!.lcStoreModeOnline,
            Icons.shopping_cart,
            AppLocalizations.of(context)!.lcStoreModeOnlineHint),
        const SizedBox(height: 10),
        option('presencial', AppLocalizations.of(context)!.lcStoreModeOnSite,
            Icons.qr_code_scanner,
            AppLocalizations.of(context)!.lcStoreModeOnSiteHint),
      ],
    );
  }

  Widget _randomMinigamesToggle() {
    final l10n = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: () => _setRandomMinigames(!_randomMinigames),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: _randomMinigames
              ? _accent.withValues(alpha: 0.18)
              : Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _randomMinigames ? _accent : Colors.white.withValues(alpha: 0.15),
            width: _randomMinigames ? 1.6 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.shuffle,
                color: _randomMinigames ? _accent : Colors.white60, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.lcMinigamesRandomTitle,
                    style: TextStyle(
                      color: _randomMinigames ? _accent : Colors.white70,
                      fontWeight: _randomMinigames
                          ? FontWeight.bold
                          : FontWeight.normal,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.lcMinigamesRandomHint,
                    style: const TextStyle(
                        color: Colors.white54, fontSize: 11, height: 1.3),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Switch(
              value: _randomMinigames,
              activeThumbColor: _accent,
              onChanged: _setRandomMinigames,
            ),
          ],
        ),
      ),
    );
  }

  Widget _randomAllNote() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: _accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _accent.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.casino, color: _accent, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.lcMinigamesRandomAllNote,
              style: const TextStyle(
                  fontSize: 12, color: Colors.white70, height: 1.3),
            ),
          ),
        ],
      ),
    );
  }

  Widget _minigamesGrid() {
    // Permitidos primero, bloqueados después.
    final permitted = PuzzleType.values
        .where((pt) => _permittedPool.contains(pt.dbValue))
        .toList();
    final locked = PuzzleType.values
        .where((pt) => !_permittedPool.contains(pt.dbValue))
        .toList();

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        ...permitted.map(_minigameChip),
        ...locked.map(_minigameChip),
      ],
    );
  }

  Widget _minigameChip(PuzzleType pt) {
    final isPermitted = _permittedPool.contains(pt.dbValue);
    final isSelected = _allowedMinigames.contains(pt.dbValue);

    if (!isPermitted) {
      // Bloqueado: atractivo pero deshabilitado con candado.
      return Opacity(
        opacity: 0.45,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock, size: 13, color: Colors.white54),
              const SizedBox(width: 6),
              Text(pt.label,
                  style: const TextStyle(
                      fontSize: 12, color: Colors.white70)),
            ],
          ),
        ),
      );
    }

    // Modo fijo: al llegar al tope (= nº de pistas), los no seleccionados se
    // ven deshabilitados. Tocarlos igual muestra el aviso del tope.
    final bool capBlocked = !_randomMinigames &&
        !isSelected &&
        _allowedMinigames.length >= _minigameSelectionCap;

    return Opacity(
      opacity: capBlocked ? 0.4 : 1.0,
      child: GestureDetector(
        onTap: () => _toggleMinigame(pt.dbValue),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? _accent.withValues(alpha: 0.22)
                : Colors.white.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? _accent : Colors.white.withValues(alpha: 0.2),
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isSelected ? Icons.check_circle : Icons.circle_outlined,
                size: 14,
                color: isSelected ? _accent : Colors.white54,
              ),
              const SizedBox(width: 6),
              Text(
                pt.label,
                style: TextStyle(
                  fontSize: 12,
                  color: isSelected ? Colors.white : Colors.white70,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _submitButton() {
    return ElevatedButton.icon(
      onPressed: _submitting ? null : _submit,
      icon: _submitting
          ? const SizedBox(
              height: 18,
              width: 18,
              child: CircularProgressIndicator(
                  strokeWidth: 2, color: Colors.white))
          : Icon(_isEditing ? Icons.save : Icons.check),
      label: Text(_submitting
          ? (_isEditing
              ? AppLocalizations.of(context)!.lcSubmitSaving
              : AppLocalizations.of(context)!.lcSubmitCreating)
          : (_isEditing
              ? AppLocalizations.of(context)!.lcSubmitSaveChanges
              : AppLocalizations.of(context)!.lcSubmitCreate)),
      style: ElevatedButton.styleFrom(
        backgroundColor: _accent,
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: const TextStyle(
            fontSize: 15, fontWeight: FontWeight.bold, letterSpacing: 0.5),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  Widget _buildStepper({
    required String label,
    required int value,
    required int min,
    required int max,
    required ValueChanged<int> onChanged,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(label,
              style: const TextStyle(
                  fontWeight: FontWeight.w500, color: Colors.white)),
        ),
        IconButton(
          icon: const Icon(Icons.remove_circle_outline, color: _accent),
          onPressed: value > min ? () => onChanged(value - 1) : null,
        ),
        SizedBox(
          width: 36,
          child: Text('$value',
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
        ),
        IconButton(
          icon: const Icon(Icons.add_circle_outline, color: _accent),
          onPressed: value < max ? () => onChanged(value + 1) : null,
        ),
      ],
    );
  }
}

/// Borrador de una pista presencial: el minijuego elegido y el texto de la
/// pista que verán los jugadores para encontrarlo.
class _ClueDraft {
  String puzzleType;
  final TextEditingController hint;

  _ClueDraft({required this.puzzleType, String hintText = ''})
      : hint = TextEditingController(text: hintText);

  void dispose() => hint.dispose();
}
