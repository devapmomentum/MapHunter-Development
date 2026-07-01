import 'dart:async';
import 'dart:ui';
import '../../../l10n/app_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../../core/theme/app_theme.dart';
import '../../game/models/event.dart';
import '../../../shared/widgets/animated_cyber_background.dart';
import '../../admin/services/sponsor_service.dart'; // NEW
import '../../admin/models/sponsor.dart'; // NEW
import '../widgets/sponsor_banner.dart'; // NEW
import '../services/sponsor_rotation_manager.dart'; // Sponsor Pool
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';
import '../../auth/providers/player_provider.dart';
import '../providers/game_request_provider.dart';
import '../providers/event_provider.dart';
import '../models/clue.dart';
import '../../events/services/event_service.dart';
import '../widgets/event_launch_countdown_overlay.dart'; // NEW: 5-second launch overlay

class EventWaitingScreen extends StatefulWidget {
  final GameEvent event;
  final VoidCallback onTimerFinished;

  const EventWaitingScreen(
      {super.key, required this.event, required this.onTimerFinished});

  @override
  State<EventWaitingScreen> createState() => _EventWaitingScreenState();
}

class _EventWaitingScreenState extends State<EventWaitingScreen>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  Timer?
      _statusPollingTimer; // P1: Polling de recuperación como red de seguridad
  Duration? _timeLeft;
  bool _waitingForAdmin =
      false; // True when countdown finished but admin hasn't started event
  bool _isNavigating =
      false; // Guard: evita doble-navegación entre Realtime y Polling
  bool _startingPrivate = false; // Creador iniciando su competencia privada
  bool _generatingPdf = false; // Creador descargando el PDF de QRs
  int _participantCount = 0;
  int _maxParticipants = 0;
  List<String> _participantNames = []; // Nombres de los inscritos (vista creador)
  late AnimationController _controller;
  late Animation<double> _pulseAnimation;

  // ── Pending online: auto-start + launch overlay state ──────────────────────
  Timer? _autoStartTimer; // polls player count after countdown hits zero
  int _playerCount = 0; // current non-spectator enrolled players
  int _minPlayersToStart = 5; // loaded from config (default 5)
  bool _isShowingLaunchCountdown =
      false; // true while the 5-s launch overlay is on
  // ────────────────────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _calculateTime();
    _loadInitialCounts(); // Load initial participant counts
    _timer =
        Timer.periodic(const Duration(seconds: 1), (_) => _calculateTime());

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // P0: Suscripción Realtime inmediata — antes de cualquier operación async
    // (antes estaba dentro de _loadSponsor(), causando una race condition)
    _setupRealtimeSubscription();

    // P1: Polling de recuperación cada 30s como red de seguridad ante fallos de Realtime para no saturar la BD
    _statusPollingTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      _checkEventStatusFromServer();
    });

    _initBannerRotation();
  }

  Timer? _bannerTimer;
  Sponsor? _currentSponsor;
  final SponsorRotationManager _sponsorRotation = SponsorRotationManager();
  List<Sponsor> _bannerPool = [];
  int _bannerIndex = 0;
  final PageController _bannerController = PageController();

  Future<void> _initBannerRotation() async {
    if (!widget.event.sponsorsEnabled) {
      if (mounted) {
        setState(() => _currentSponsor = null);
      }
      return;
    }

    await _sponsorRotation.loadPool(widget.event.id);
    if (!mounted) return;

    _bannerPool = _sponsorRotation.pool
        .where((s) => s.hasSponsoredByBanner)
        .toList();
    _bannerIndex = 0;

    if (_bannerPool.isNotEmpty) {
      setState(() => _currentSponsor = _bannerPool.first);
    }

    if (_bannerPool.length <= 1) return;
    _bannerTimer = Timer.periodic(const Duration(seconds: 12), (_) {
      if (mounted) _setNextSponsor();
    });
  }

  void _setNextSponsor() {
    if (_bannerPool.isEmpty) {
      if (mounted && _currentSponsor != null) {
        setState(() => _currentSponsor = null);
      }
      return;
    }

    _bannerIndex = (_bannerIndex + 1) % _bannerPool.length;
    final next = _bannerPool[_bannerIndex];
    if (next.id != _currentSponsor?.id) {
      setState(() => _currentSponsor = next);
      _bannerController.animateToPage(
        _bannerIndex,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
      );
    }
  }

  Future<void> _loadInitialCounts() async {
    final requestProvider = Provider.of<GameRequestProvider>(context, listen: false);
    final eventProvider = Provider.of<EventProvider>(context, listen: false);

    try {
      final count = await requestProvider.getParticipantCount(widget.event.id);
      int maxP = widget.event.maxParticipants;
      
      try {
        final event = eventProvider.events.firstWhere((e) => e.id == widget.event.id);
        maxP = event.maxParticipants;
      } catch (_) {}

      if (mounted) {
        setState(() {
          _participantCount = count;
          _maxParticipants = maxP;
        });
      }
    } catch (e) {
      debugPrint("Error loading initial counts: $e");
    }

    // El creador ve la lista de inscritos en vivo.
    if (_isPrivateOwner) _fetchParticipantNames();
  }

  /// Carga los nombres de los inscritos (no espectadores) para mostrarlos al
  /// creador en la sala unificada.
  Future<void> _fetchParticipantNames() async {
    try {
      final supabase = Supabase.instance.client;
      final players = await supabase
          .from('game_players')
          .select('user_id')
          .eq('event_id', widget.event.id)
          .not('status', 'in', '(spectator,banned)');

      final ids = players
          .map((p) => p['user_id']?.toString())
          .whereType<String>()
          .toList();
      if (ids.isEmpty) {
        if (mounted) setState(() => _participantNames = []);
        return;
      }

      final profiles = await supabase
          .from('profiles')
          .select('id, name')
          .inFilter('id', ids);

      final names = profiles
          .map((p) => (p['name'] ?? '').toString())
          .where((n) => n.isNotEmpty)
          .toList()
        ..sort();

      if (mounted) setState(() => _participantNames = names);
    } catch (e) {
      debugPrint('⚠️ Error fetching participant names: $e');
    }
  }

  /// QR de acceso a la competencia (igual formato que el escáner espera).
  String get _eventQrData => 'EVENT:${widget.event.id}:${widget.event.pin}';

  /// QR de la tienda presencial (solo si la tienda es presencial).
  String get _storeQrData => 'STORE:${widget.event.id}:online';

  bool get _isOnlineEvent => widget.event.type == 'online';
  bool get _isPresentialStore => widget.event.storeMode == 'presencial';

  /// Genera y comparte el PDF con el QR de acceso (y, en presencial, los QRs de
  /// pista y de tienda) para que el creador los imprima/coloque.
  Future<void> _exportPdf() async {
    if (_generatingPdf) return;
    setState(() => _generatingPdf = true);
    try {
      // En online solo se necesita el QR de acceso; las pistas se juegan dentro
      // de la app. Solo presencial requiere QRs físicos de pista.
      final clues = _isOnlineEvent
          ? const <Clue>[]
          : await EventService(Supabase.instance.client)
              .fetchCluesForEvent(widget.event.id);

      final doc = pw.Document();
      final font = await PdfGoogleFonts.nunitoBold();

      pw.Widget qrPage(String data, String label, String sub) {
        return pw.Center(
          child: pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Text(label, style: pw.TextStyle(font: font, fontSize: 26)),
              pw.SizedBox(height: 8),
              if (sub.isNotEmpty)
                pw.Text(sub, style: pw.TextStyle(font: font, fontSize: 14)),
              pw.SizedBox(height: 24),
              pw.BarcodeWidget(
                barcode: pw.Barcode.qrCode(),
                data: data,
                width: 320,
                height: 320,
              ),
              pw.SizedBox(height: 16),
              pw.Text(data, style: pw.TextStyle(font: font, fontSize: 12)),
            ],
          ),
        );
      }

      // Página de acceso (PIN)
      doc.addPage(pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (_) => qrPage(_eventQrData, widget.event.title,
            AppLocalizations.of(context)!.gmPdfAccessPin(widget.event.pin)),
      ));

      // QR de tienda (solo si la tienda es presencial)
      if (_isPresentialStore) {
        doc.addPage(pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (_) => qrPage(
            _storeQrData,
            AppLocalizations.of(context)!.gmPowersStore,
            AppLocalizations.of(context)!.gmStoreQrHint,
          ),
        ));
      }

      // Una página por pista
      for (int i = 0; i < clues.length; i++) {
        final Clue c = clues[i];
        doc.addPage(pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (_) =>
              qrPage('CLUE:${widget.event.id}:${c.id}', AppLocalizations.of(context)!.gmClueNumber((i + 1).toString()), c.title),
        ));
      }

      await Printing.sharePdf(
        bytes: await doc.save(),
        filename:
            'competencia_${widget.event.title.replaceAll(RegExp(r'\s+'), '_')}.pdf',
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(AppLocalizations.of(context)!.gmPdfGenerationError(e.toString())),
              backgroundColor: AppTheme.dangerRed),
        );
      }
    } finally {
      if (mounted) setState(() => _generatingPdf = false);
    }
  }

  RealtimeChannel? _eventChannel;
  RealtimeChannel? _playersChannel;

  void _setupRealtimeSubscription() {
    try {
      debugPrint(
          "🔍 Setting up realtime subscription for event: ${widget.event.id}");
      _eventChannel = Supabase.instance.client
          .channel('public:events:${widget.event.id}')
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'events',
            filter: PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'id',
              value: widget.event.id,
            ),
            callback: (payload) {
              if (payload.eventType == PostgresChangeEvent.delete) {
                debugPrint("❌ Event DELETED via Realtime.");
                _showCancelledDialog(manuallyCanceled: true);
                return;
              }
              debugPrint("🔔 Event update received: ${payload.newRecord}");
              final newStatus = payload.newRecord['status'];
              if (newStatus == 'active') {
                debugPrint(
                    "✅ Event is now ACTIVE via Realtime! Triggering navigation...");
                _triggerNavigation();
              } else if (newStatus == 'cancelled') {
                debugPrint("❌ Event CANCELLED via Realtime.");
                _showCancelledDialog(manuallyCanceled: true);
              }
            },
          )
          .subscribe();

      // Suscripción a game_players para actualizar conteo en tiempo real
      _playersChannel = Supabase.instance.client
          .channel('public:game_players:${widget.event.id}')
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'game_players',
            filter: PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'event_id',
              value: widget.event.id,
            ),
            callback: (payload) {
              debugPrint('👥 game_players change detected, refreshing count...');
              _refreshParticipantCount();
            },
          )
          .subscribe();
    } catch (e) {
      debugPrint("❌ Error setting up realtime subscription: $e");
    }
  }

  /// Re-queries player count from DB and updates the UI state.
  Future<void> _refreshParticipantCount() async {
    if (!mounted) return;
    try {
      final resp = await Supabase.instance.client
          .from('game_players')
          .select('id')
          .eq('event_id', widget.event.id)
          .not('status', 'in', '(spectator,banned)')
          .count();
      if (mounted) {
        setState(() => _participantCount = resp.count ?? 0);
      }
      if (_isPrivateOwner) _fetchParticipantNames();
    } catch (e) {
      debugPrint('❌ _refreshParticipantCount error: $e');
    }
  }

  /// Centraliza el trigger de navegación para evitar dobles llamadas
  /// entre Realtime y Polling (Bug #5 guard).
  /// For online events: shows the 5-second launch countdown overlay first.
  void _triggerNavigation() {
    if (_isNavigating || !mounted) return;
    _isNavigating = true;
    _timer?.cancel();
    _statusPollingTimer?.cancel();
    _autoStartTimer?.cancel();
    debugPrint("🚀 EventWaiting: _triggerNavigation() called");

    if (widget.event.type == 'online') {
      // Show 5-second launch countdown then navigate
      if (mounted) {
        setState(() => _isShowingLaunchCountdown = true);
      }
      // Navigation happens inside the overlay's onComplete callback (see build)
    } else {
      // Presential events: navigate immediately as before
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.onTimerFinished();
      });
    }
  }

  /// ¿El usuario actual es el creador de esta competencia privada?
  bool get _isPrivateOwner {
    if (!widget.event.isPrivate) return false;
    final uid = Supabase.instance.client.auth.currentUser?.id;
    return uid != null && uid == widget.event.createdByAdminId;
  }

  /// Diálogo de confirmación antes de iniciar (acción irreversible para
  /// el estado de la sala: el evento pasa a 'active' para todos).
  Future<bool> _confirmStart() async {
    final int others = (_participantCount - 1).clamp(0, 9999);
    final String body = others <= 0
        ? AppLocalizations.of(context)!.gmConfirmStartAloneBody
        : AppLocalizations.of(context)!.gmConfirmStartWithOthersBody(others);

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF15131A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: AppTheme.lGoldAction.withOpacity(0.4)),
        ),
        title: Row(
          children: [
            const Icon(Icons.flag_rounded, color: AppTheme.lGoldAction),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                AppLocalizations.of(context)!.gmStartCompetitionQuestion,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          body,
          style: const TextStyle(color: Colors.white70, height: 1.4),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(AppLocalizations.of(context)!.cancel,
                style: const TextStyle(color: Colors.white60)),
          ),
          ElevatedButton.icon(
            onPressed: () => Navigator.of(ctx).pop(true),
            icon: const Icon(Icons.play_arrow_rounded, size: 20),
            label: Text(AppLocalizations.of(context)!.gmYesStart),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.lGoldAction,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  /// Inicio EXCLUSIVO del creador para una competencia privada.
  /// No exige mínimo de jugadores: puede iniciar aunque esté solo.
  /// Avisa al creador cuando no hay suficientes participantes para iniciar
  /// (debe quedar al menos un perdedor: participantes > ganadores).
  Future<void> _showNotEnoughParticipantsDialog(int winners) async {
    final int needed = winners + 1;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF15131A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: AppTheme.warningOrange.withOpacity(0.5)),
        ),
        title: Row(
          children: [
            const Icon(Icons.groups_rounded, color: AppTheme.warningOrange),
            const SizedBox(width: 10),
            Expanded(
              child: Text(AppLocalizations.of(context)!.gmNotEnoughParticipantsTitle,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18)),
            ),
          ],
        ),
        content: Text(
          AppLocalizations.of(context)!.gmNotEnoughParticipantsBody(
              _participantCount, winners, needed),
          style: const TextStyle(color: Colors.white70, height: 1.4),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.lGoldAction,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(AppLocalizations.of(context)!.understood),
          ),
        ],
      ),
    );
  }

  Future<void> _startPrivateCompetition() async {
    if (_startingPrivate || _isNavigating) return;

    // Guard proactivo: debe quedar al menos un perdedor. Si los inscritos no
    // superan a los ganadores configurados, avisamos al creador y NO iniciamos.
    // (El servidor lo vuelve a validar en start_event como fuente de verdad.)
    final int winners = widget.event.configuredWinners;
    if (_participantCount <= winners) {
      await _showNotEnoughParticipantsDialog(winners);
      return;
    }

    final confirmed = await _confirmStart();
    if (!confirmed || !mounted) return;

    setState(() => _startingPrivate = true);
    try {
      await context.read<EventProvider>().startEvent(widget.event.id);
      // El evento pasó a 'active': navegar al juego (Realtime/Polling también
      // lo detectará para el resto de participantes).
      if (mounted) _triggerNavigation();
    } catch (e) {
      if (!mounted) return;
      setState(() => _startingPrivate = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.gmCouldNotStart(
              e.toString().replaceFirst('Exception: ', ''))),
          backgroundColor: AppTheme.dangerRed,
        ),
      );
    }
  }

  /// P1+P3: Consulta el estado del evento directamente al servidor.
  /// Actúa como red de seguridad cuando Realtime falla, se pierde o llega tarde.
  Future<void> _checkEventStatusFromServer() async {
    if (_isNavigating || !mounted) return;
    try {
      final response = await Supabase.instance.client
          .from('events')
          .select('status, current_participants, max_participants')
          .eq('id', widget.event.id)
          .maybeSingle(); // maybeSingle so a missing row doesn't throw
      if (response == null) {
        debugPrint("❌ Polling detected event DELETED.");
        if (mounted) _showCancelledDialog(manuallyCanceled: true);
        return;
      }
      final status = response['status'] as String?;
      final count = (response['current_participants'] as num?)?.toInt() ?? 0;
      final maxP = (response['max_participants'] as num?)?.toInt() ?? 0;

      // Se apaga el print de polling para no generar ruido en consola ('⏳ Polling event status: $status, participants: $count/$maxP')
      
      if (mounted) {
        setState(() {
          _participantCount = count;
          _maxParticipants = maxP;
        });
      }

      if ((status == 'active' || status == 'completed') && mounted) {
        debugPrint(
            "✅ Polling detected event is now ACTIVE! Triggering navigation...");
        _triggerNavigation();
      } else if (status == 'cancelled' && mounted) {
        debugPrint("❌ Polling detected event CANCELLED.");
        _showCancelledDialog(manuallyCanceled: true);
      }
    } catch (e) {
      debugPrint("❌ Error polling event status: $e");
    }
  }

  // ── Cancellation dialog ─────────────────────────────────────────────────────
  bool _cancelDialogShown = false;

  void _showCancelledDialog({bool manuallyCanceled = false}) {
    if (_cancelDialogShown || !mounted) return;
    _cancelDialogShown = true;
    // Stop all active timers
    _timer?.cancel();
    _statusPollingTimer?.cancel();
    _autoStartTimer?.cancel();

    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1D),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        icon: const Icon(Icons.cancel_outlined,
            color: Colors.redAccent, size: 48),
        title: Text(
          AppLocalizations.of(context)!.eventCancelled,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontFamily: 'Orbitron',
          ),
        ),
        content: Text(
          manuallyCanceled
              ? AppLocalizations.of(context)!.eventCanceledByAdminDesc
              : AppLocalizations.of(context)!.notEnoughPlayersDesc(
                  _minPlayersToStart.toString(), _playerCount.toString()),
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white70, height: 1.5),
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: () {
                Navigator.of(context).pop(); // close dialog
                Navigator.of(context).pop(); // back to scenarios
              },
              child: Text(AppLocalizations.of(context)!.backToRooms,
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
  // ────────────────────────────────────────────────────────────────────────────

  /// Starts polling player count every 3 s once the countdown hits zero.
  /// On each tick: updates [_playerCount] and calls [_tryAutoStart].
  void _startAutoStartPolling() {
    if (widget.event.type != 'online' || !widget.event.isAutomated) return;
    _autoStartTimer?.cancel();
    _tryAutoStart(); // immediate first check
    _autoStartTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      _tryAutoStart();
    });
  }

  /// Fetches current player count, updates UI, and attempts to resolve the
  /// event via the `auto_start_online_event` RPC:
  ///   - countdown not expired → no-op (future tick will retry)
  ///   - enough players         → activate (→ launch overlay)
  ///   - not enough players     → server cancels event (→ cancellation dialog)
  Future<void> _tryAutoStart() async {
    if (_isNavigating || !mounted) return;
    try {
      // Count current players for display
      final countResp = await Supabase.instance.client
          .from('game_players')
          .select('id')
          .eq('event_id', widget.event.id)
          .neq('status', 'spectator')
          .neq('status', 'banned')
          .count();
      final count = countResp.count ?? 0;
      if (mounted) setState(() => _playerCount = count);

      // Attempt activation via RPC
      final result = await Supabase.instance.client.rpc(
        'auto_start_online_event',
        params: {'p_event_id': widget.event.id},
      );
      debugPrint('🎯 auto_start_online_event result: $result');

      if (result is Map) {
        final minRequired = result['required'];
        if (minRequired != null && mounted) {
          setState(() => _minPlayersToStart = (minRequired as num).toInt());
        }

        if (result['success'] == true && mounted && !_isNavigating) {
          debugPrint('✅ Event auto-started! Triggering navigation...');
          _triggerNavigation();
        } else if (result['cancelled'] == true && mounted) {
          debugPrint('❌ Event cancelled by server (not enough players).');
          _autoStartTimer?.cancel();
          _showCancelledDialog();
        }
      }
    } catch (e) {
      debugPrint('❌ _tryAutoStart error: $e');
    }
  }
  // ────────────────────────────────────────────────────────────────────────────

  void _calculateTime() {
    // PRIORIDAD AL ESTADO: Si el evento ya está activo o completado, omitir cuenta regresiva
    if (widget.event.status == 'active' || widget.event.status == 'completed') {
      _timer?.cancel();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.onTimerFinished();
      });
      return;
    }
    // Si el evento fue cancelado antes de que el timer calcule, mostrar dialog
    if (widget.event.status == 'cancelled') {
      _timer?.cancel();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _showCancelledDialog(manuallyCanceled: true);
      });
      return;
    }

    final target = widget.event.date.toLocal();
    final current = DateTime.now();

    if (target.isAfter(current)) {
      // Still counting down
      if (mounted) {
        setState(() {
          _timeLeft = target.difference(current);
          _waitingForAdmin = false;
        });
      }
    } else {
      // Countdown reached zero.
      // For ONLINE events: auto-start when min_players_to_start are enrolled.
      // For PRESENTIAL events: wait for admin via start_event RPC.
      _timer?.cancel();
      if (mounted) {
        setState(() {
          _timeLeft = Duration.zero;
          _waitingForAdmin = true;
        });
      }
      debugPrint("⏳ Countdown finished for event ${widget.event.id}.");
      // P3: Verificar estado en servidor al llegar a cero (puede que el admin ya inició)
      _checkEventStatusFromServer();
      // Only auto-start for automated online events; manual events wait for admin
      if (widget.event.isAutomated) _startAutoStartPolling();
    }
  }

  @override
  void dispose() {
    _eventChannel?.unsubscribe();
    _playersChannel?.unsubscribe();
    _timer?.cancel();
    _statusPollingTimer?.cancel();
    _autoStartTimer?.cancel();
    _bannerTimer?.cancel();
    _bannerController.dispose();
    _controller.dispose();
    super.dispose();
  }

  Widget _lobbyGlassCard({required Widget child, Color? borderColor}) {
    final accent = borderColor ?? AppTheme.lGoldAction;
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 18),
          decoration: BoxDecoration(
            color: const Color(0xFF0D0D0F).withOpacity(0.55),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: accent.withOpacity(0.4), width: 1.2),
          ),
          child: child,
        ),
      ),
    );
  }

  /// Vista del CREADOR: código de acceso (QR + PIN), inscritos en vivo y
  /// descarga de los QRs de pista. El botón de iniciar vive abajo (sticky).
  Widget _buildOwnerLobbyPanel() {
    const accent = AppTheme.lGoldAction;
    final double screenH = MediaQuery.of(context).size.height;
    final double qrSize = screenH < 760 ? 140 : 180;
    return Column(
      children: [
        _lobbyGlassCard(
          child: Column(
            children: [
              Text(AppLocalizations.of(context)!.gmAccessCode,
                  style: const TextStyle(
                      fontSize: 12,
                      letterSpacing: 2,
                      color: Colors.white60,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 14),
              // QR sobre tarjeta blanca para contraste/escaneo.
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: QrImageView(
                  data: _eventQrData,
                  size: qrSize,
                  backgroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                widget.event.pin,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 6,
                  color: accent,
                ),
              ),
              TextButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: widget.event.pin));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(AppLocalizations.of(context)!.gmPinCopied)),
                  );
                },
                icon: const Icon(Icons.copy, size: 16, color: Colors.white70),
                label: Text(AppLocalizations.of(context)!.gmCopyPin,
                    style: const TextStyle(color: Colors.white70)),
              ),
              Text(
                AppLocalizations.of(context)!.gmShareCodeHint,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Inscritos en vivo
        _lobbyGlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.groups_rounded, color: accent, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    AppLocalizations.of(context)!.gmEnrolledCount(_participantCount.toString()),
                    style: const TextStyle(
                        fontSize: 13,
                        letterSpacing: 1.5,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (_participantNames.isEmpty)
                Text(
                  AppLocalizations.of(context)!.gmNobodyJoinedYet,
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    // Limitamos los chips visibles para no crecer sin control
                    // cuando hay muchos inscritos; el resto se resume en "+N".
                    ..._participantNames.take(10).map((name) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: accent.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: accent.withOpacity(0.4)),
                          ),
                          child: Text(name,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 12)),
                        )),
                    if (_participantNames.length > 10)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(20),
                          border:
                              Border.all(color: Colors.white.withOpacity(0.25)),
                        ),
                        child: Text(AppLocalizations.of(context)!.gmMoreCount((_participantNames.length - 10).toString()),
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 12)),
                      ),
                  ],
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Descargar PDF de QRs
        OutlinedButton.icon(
          onPressed: _generatingPdf ? null : _exportPdf,
          icon: _generatingPdf
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: accent))
              : const Icon(Icons.picture_as_pdf),
          label: Text(_generatingPdf
              ? AppLocalizations.of(context)!.gmGeneratingPdf
              : (_isOnlineEvent
                  ? AppLocalizations.of(context)!.gmDownloadAccessPdf
                  : AppLocalizations.of(context)!.gmDownloadCluePdf)),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            side: const BorderSide(color: accent, width: 1.4),
            foregroundColor: accent,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14)),
          ),
        ),
      ],
    );
  }

  /// Vista del PARTICIPANTE en una competencia privada: espera al creador.
  /// No muestra el QR ni el botón de iniciar.
  Widget _buildParticipantWaitingPanel() {
    return _lobbyGlassCard(
      borderColor: Colors.orangeAccent,
      child: Column(
        children: [
          const Icon(Icons.hourglass_top_rounded,
              color: Colors.orangeAccent, size: 36),
          const SizedBox(height: 12),
          Text(
            AppLocalizations.of(context)!.gmEnrolledLabel(_participantCount.toString()),
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2),
          ),
          const SizedBox(height: 8),
          Text(
            AppLocalizations.of(context)!.gmStayTunedHint,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final playerProvider = context.watch<PlayerProvider>();
    final isDarkMode = playerProvider.isDarkMode;

    // Determine dynamic content based on state
    final bool isOnlineEvent = widget.event.type == 'online';
    // Automated online events auto-start; manual online events require admin
    final bool isAutomatedOnline = isOnlineEvent && widget.event.isAutomated;
    final bool isWaitingPlayers = _waitingForAdmin && isAutomatedOnline;
    final bool isWaitingAdmin = _waitingForAdmin && !isAutomatedOnline;

    // Competencia privada: el creador inicia manualmente; el resto espera a él.
    final bool isPrivate = widget.event.isPrivate;
    final bool isOwner = _isPrivateOwner;

    // Modo compacto: la vista privada es densa (QR + inscritos + PDF) y en
    // pantallas bajas el header decorativo empuja el contenido. Compactamos
    // el héroe y los espaciados para minimizar el scroll sin romper el estilo.
    final double screenHeight = MediaQuery.of(context).size.height;
    final bool isCompact = isPrivate || screenHeight < 760;

    final String headerText = _waitingForAdmin
        ? (isPrivate
            ? AppLocalizations.of(context)!.waitingRoom
            : (isAutomatedOnline
                ? AppLocalizations.of(context)!.waitingRoom
                : AppLocalizations.of(context)!.countdownFinished))
        : AppLocalizations.of(context)!.getReady;
    final String titleText = _waitingForAdmin
        ? (isPrivate
            ? (isOwner
                ? AppLocalizations.of(context)!.privateAllReady
                : AppLocalizations.of(context)!.waitingCreator)
            : (isAutomatedOnline
                ? AppLocalizations.of(context)!.waitingPlayers
                : AppLocalizations.of(context)!.waitingAdmin))
        : AppLocalizations.of(context)!.adventureStartsSoon;
    final String subtitleText = _waitingForAdmin
        ? (isPrivate
            ? (isOwner
                ? AppLocalizations.of(context)!.privateOwnerStartHint
                : AppLocalizations.of(context)!.privateWaitingCreatorDesc)
            : (isAutomatedOnline
                ? AppLocalizations.of(context)!.waitingPlayersDesc(_minPlayersToStart.toString())
                : AppLocalizations.of(context)!.waitingAdminDesc))
        : AppLocalizations.of(context)!.treasureAwaitsDesc;
    final IconData iconData = _waitingForAdmin
        ? (isPrivate
            ? (isOwner ? Icons.flag_rounded : Icons.groups_rounded)
            : (isAutomatedOnline ? Icons.people : Icons.admin_panel_settings))
        : Icons.hourglass_empty;

    // LOGIN CLARO STYLE COLORS
    final Color dGoldMain = const Color(0xFFFECB00);
    final Color lBrandMain = const Color(0xFF5A189A);
    final Color lTextPrimary = const Color(0xFF1A1A1D);
    final Color lTextSecondary = const Color(0xFF4A4A5A);

    final Color primaryAccent = isDarkMode ? AppTheme.accentGold : lBrandMain;
    final Color secondaryAccent =
        isDarkMode ? AppTheme.secondaryPink : dGoldMain;

    final Color iconColor =
        _waitingForAdmin ? Colors.orangeAccent : primaryAccent;
    final Color headerColor =
        _waitingForAdmin ? Colors.orangeAccent : primaryAccent;
    final Color glowColor = _waitingForAdmin
        ? Colors.orangeAccent.withOpacity(0.2)
        : secondaryAccent.withOpacity(0.2);
    final Color borderColor = _waitingForAdmin
        ? Colors.orangeAccent.withOpacity(0.5)
        : primaryAccent.withOpacity(0.5);

    final Color currentCardBg = isDarkMode
        ? Colors.white.withOpacity(0.05)
        : Colors.white.withOpacity(0.9);
    final Color currentTitleColor = Colors.white;
    final Color currentSubtitleColor = Colors.white70;
    final Color currentBorderColor =
        (isDarkMode ? secondaryAccent : primaryAccent).withOpacity(0.3);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // Background Image (hero.png for Dark, loginclaro.png for Light)
          Positioned.fill(
            child: isDarkMode
                ? Image.asset(
                    'assets/images/hero.png',
                    fit: BoxFit.cover,
                  )
                : Image.asset(
                    'assets/images/loginclaro.png',
                    fit: BoxFit.cover,
                  ),
          ),
          // Subtle Overlay
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(isDarkMode ? 0.4 : 0.2),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Center(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 24, vertical: isCompact ? 10 : 24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Icon with pulse
                          ScaleTransition(
                            scale: _pulseAnimation,
                            child: Container(
                              padding: EdgeInsets.all(isCompact ? 16 : 30),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: primaryAccent.withOpacity(0.1),
                                border:
                                    Border.all(color: borderColor, width: 2),
                                boxShadow: [
                                  BoxShadow(
                                    color: glowColor,
                                    blurRadius: 30,
                                    spreadRadius: 10,
                                  ),
                                ],
                              ),
                              child: Icon(iconData,
                                  size: isCompact ? 40 : 60, color: iconColor),
                            ),
                          ),
                          SizedBox(height: isCompact ? 18 : 50),

                          Text(
                            headerText,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: headerColor,
                              fontWeight: FontWeight.w900,
                              fontFamily: 'Orbitron',
                              letterSpacing: 3,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            titleText,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: currentTitleColor,
                              fontWeight: FontWeight.w900,
                              fontFamily: 'Orbitron',
                              fontSize: 24,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            subtitleText,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: currentSubtitleColor,
                              fontSize: 14,
                              height: 1.5,
                            ),
                          ),

                          SizedBox(height: isCompact ? 24 : 60),

                          // ── Competencia privada: vista unificada ──
                          // Creador: QR de acceso + PIN + inscritos + PDF.
                          // Participante: espera al creador (sin QR).
                          if (isPrivate && isOwner)
                            _buildOwnerLobbyPanel()
                          else if (isPrivate)
                            _buildParticipantWaitingPanel()
                          // Countdown or Admin Wait indicator
                          else if (_waitingForAdmin)
                            // Admin-wait state
                            ClipRRect(
                              borderRadius: BorderRadius.circular(24),
                              child: BackdropFilter(
                                filter:
                                    ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                                child: Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF0D0D0F)
                                        .withOpacity(0.6),
                                    borderRadius: BorderRadius.circular(24),
                                    border: Border.all(
                                        color: Colors.orangeAccent
                                            .withOpacity(0.6),
                                        width: 1.5),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.orangeAccent
                                            .withOpacity(0.05),
                                        blurRadius: 20,
                                      ),
                                    ],
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 30, vertical: 25),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: Colors.orangeAccent
                                            .withOpacity(0.2),
                                        width: 1.0,
                                      ),
                                      color:
                                          Colors.orangeAccent.withOpacity(0.02),
                                    ),
                                    child: Column(
                                      children: [
                                        Icon(
                                          isAutomatedOnline
                                              ? Icons.people
                                              : Icons.sync,
                                          color: Colors.orangeAccent,
                                          size: 32,
                                        ),
                                        const SizedBox(height: 12),
                                        Text(
                                          isAutomatedOnline
                                              ? AppLocalizations.of(context)!.waitingPlayers.toUpperCase()
                                              : AppLocalizations.of(context)!.waitingManualStart,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w900,
                                            fontFamily: 'Orbitron',
                                            letterSpacing: 1.5,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        if (isAutomatedOnline) ...[
                                          // Player count progress bar
                                          RichText(
                                            textAlign: TextAlign.center,
                                            text: TextSpan(
                                              style: const TextStyle(
                                                color: Colors.white70,
                                                fontSize: 14,
                                                fontFamily: 'Orbitron',
                                              ),
                                              children: [
                                                TextSpan(
                                                  text: '$_playerCount',
                                                  style: const TextStyle(
                                                    color: Colors.orangeAccent,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 28,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text:
                                                      ' / $_minPlayersToStart',
                                                  style: const TextStyle(
                                                    color: Colors.white54,
                                                    fontSize: 18,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            _playerCount >= _minPlayersToStart
                                            ? AppLocalizations.of(context)!.startingSoon
                                            : AppLocalizations.of(context)!.minPlayersToStartLabel,
                                            style: const TextStyle(
                                              color: Colors.white54,
                                              fontSize: 11,
                                            ),
                                          ),
                                        ] else ...[
                                          RichText(
                                            textAlign: TextAlign.center,
                                            text: TextSpan(
                                              style: const TextStyle(
                                                color: Colors.white70,
                                                fontSize: 12,
                                                fontFamily: 'Roboto',
                                              ),
                                              children: [
                                                TextSpan(text: AppLocalizations.of(context)!.adminMustPressPlay),
                                                const TextSpan(
                                                  text: " PLAY",
                                                  style: TextStyle(
                                                    color: Colors.orangeAccent,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        const SizedBox(height: 12),
                                        Text(
                                          AppLocalizations.of(context)!.participantsCount(_participantCount.toString(), _maxParticipants.toString()),
                                          style: const TextStyle(
                                            color: Colors.orangeAccent,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Orbitron',
                                          ),
                                        ),
                                        ], // closes else branch
                                      ], // closes Column.children
                                    ),
                                  ),
                                ),
                              ),
                            )
                          else if (_timeLeft != null)
                            // Normal countdown state
                            ClipRRect(
                              borderRadius: BorderRadius.circular(24),
                              child: BackdropFilter(
                                filter:
                                    ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                                child: Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF0D0D0F)
                                        .withOpacity(0.6),
                                    borderRadius: BorderRadius.circular(24),
                                    border: Border.all(
                                        color: currentBorderColor, width: 1.5),
                                    boxShadow: [
                                      BoxShadow(
                                        color: (isDarkMode
                                                ? secondaryAccent
                                                : primaryAccent)
                                            .withOpacity(0.05),
                                        blurRadius: 20,
                                      ),
                                    ],
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 30, vertical: 25),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: (isDarkMode
                                                ? secondaryAccent
                                                : primaryAccent)
                                            .withOpacity(0.2),
                                        width: 1.0,
                                      ),
                                      color: (isDarkMode
                                              ? secondaryAccent
                                              : primaryAccent)
                                          .withOpacity(0.02),
                                    ),
                                    child: Column(
                                      children: [
                                        Text(
                                          AppLocalizations.of(context)!.timeRemaining,
                                          style: TextStyle(
                                            color: currentSubtitleColor,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w900,
                                            fontFamily: 'Orbitron',
                                            letterSpacing: 1.5,
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          "${_timeLeft!.inDays}${AppLocalizations.of(context)!.daysShort} ${_timeLeft!.inHours % 24}${AppLocalizations.of(context)!.hoursShort} ${_timeLeft!.inMinutes % 60}${AppLocalizations.of(context)!.minutesShort} ${_timeLeft!.inSeconds % 60}${AppLocalizations.of(context)!.secondsShort}",
                                          style: TextStyle(
                                            color: isDarkMode
                                                ? Colors.white
                                                : lBrandMain,
                                            fontSize: 28,
                                            fontWeight: FontWeight.w900,
                                            fontFamily: 'Orbitron',
                                            fontFeatures: const [
                                              FontFeature.tabularFigures()
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          AppLocalizations.of(context)!.participantsCount(_participantCount.toString(), _maxParticipants.toString()),
                                          style: TextStyle(
                                            color: (isDarkMode ? secondaryAccent : primaryAccent).withOpacity(0.8),
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Orbitron',
                                          ),
                                        ),

                                        
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),

                          // Sponsor Banner (Part of flow now)
                          if (_bannerPool.isNotEmpty)
                            Padding(
                              padding:
                                  const EdgeInsets.only(top: 20, bottom: 8),
                              child: SizedBox(
                                height: 90,
                                child: PageView.builder(
                                  controller: _bannerController,
                                  itemCount: _bannerPool.length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    final sponsor = _bannerPool[index];
                                    return SponsorBanner(
                                      sponsor: sponsor,
                                      onImpression: () => _sponsorRotation
                                          .trackImpression(sponsor,
                                              context: 'event_waiting'),
                                      onTap: () => _sponsorRotation.trackClick(
                                          sponsor,
                                          context: 'event_waiting'),
                                    );
                                  },
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  ),
                ),
                // Barra de acciones inferior fija (no se superpone al contenido)
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 8, 0, 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // INICIO EXCLUSIVO DEL CREADOR (Competencia privada).
                      // Sin mínimo de jugadores: puede iniciar aunque esté solo.
                      if (_isPrivateOwner)
                        Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 32, vertical: 8),
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.lGoldAction,
                              foregroundColor: Colors.black,
                              padding:
                                  const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              elevation: 0,
                            ),
                            onPressed:
                                _startingPrivate ? null : _startPrivateCompetition,
                            icon: _startingPrivate
                                ? const SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2, color: Colors.black))
                                : const Icon(Icons.play_arrow_rounded),
                            label: Text(
                              _startingPrivate
                                  ? AppLocalizations.of(context)!.gmStarting
                                  : AppLocalizations.of(context)!.gmStartCompetition,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  letterSpacing: 1.0),
                            ),
                          ),
                        ),
                      // DEV BYPASS: Only visible for admin role
                      Consumer<PlayerProvider>(
                        builder: (context, playerProv, _) {
                          final player = playerProv.currentPlayer;
                          if (player == null || !player.isAdmin)
                            return const SizedBox.shrink();
                          return Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 40, vertical: 4),
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange.shade800,
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  side: BorderSide(
                                      color: Colors.orange.shade400,
                                      width: 1.5),
                                ),
                                elevation: 0,
                              ),
                              onPressed: () {
                                _timer?.cancel();
                                widget.onTimerFinished();
                              },
                              icon: const Icon(Icons.developer_mode, size: 18),
                              label: Text(AppLocalizations.of(context)!.gmDevSkipWait,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14)),
                            ),
                          );
                        },
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(
                          AppLocalizations.of(context)!.backToScenarios,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                            shadows: [
                              Shadow(
                                color: Colors.black,
                                blurRadius: 8,
                                offset: Offset(0, 2),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // ── 5-second launch countdown: shown when online event goes active ──
          if (_isShowingLaunchCountdown)
            Positioned.fill(
              child: EventLaunchCountdownOverlay(
                onComplete: () {
                  if (mounted) widget.onTimerFinished();
                },
              ),
            ),
        ],
      ),
    );
  }
}
