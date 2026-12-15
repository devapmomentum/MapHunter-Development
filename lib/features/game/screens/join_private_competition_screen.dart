import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/providers/player_provider.dart';
import '../models/event.dart';
import '../providers/event_provider.dart';
import '../../layouts/screens/home_screen.dart';
import 'qr_scanner_screen.dart';

/// Pantalla de acceso directo a una COMPETENCIA PRIVADA mediante:
///   * PIN alfanumérico, o
///   * Escaneo de un QR con payload `EVENT:{event_id}:{pin}`.
///
/// Salta los listados públicos y lleva al usuario al flujo de unión
/// (GameRequestScreen) de la competencia encontrada.
///
/// Estética de juego: fondo día/noche (`PlayerProvider.isDarkMode`) y
/// contenedor translúcido (glass).
class JoinPrivateCompetitionScreen extends StatefulWidget {
  const JoinPrivateCompetitionScreen({super.key});

  @override
  State<JoinPrivateCompetitionScreen> createState() =>
      _JoinPrivateCompetitionScreenState();
}

class _JoinPrivateCompetitionScreenState
    extends State<JoinPrivateCompetitionScreen> {
  final TextEditingController _pinController = TextEditingController();
  bool _isLoading = false;
  String? _error;

  static const Color _accent = Color(0xFF00F0FF); // Cian (identidad "unirse")

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  /// Extrae el PIN de un texto escaneado. Acepta:
  ///   * `EVENT:{id}:{pin}`  -> devuelve {pin}
  ///   * `{pin}`             -> devuelve el texto tal cual
  String _extractPin(String raw) {
    final value = raw.trim();
    if (value.toUpperCase().startsWith('EVENT:')) {
      final parts = value.split(':');
      final isLegacyPinLabelFormat =
          parts.length == 4 && parts[2].trim().toUpperCase() == 'PIN';
      if (isLegacyPinLabelFormat) return parts[3].trim();
      if (parts.length >= 3) return parts[2].trim();
      if (parts.length == 2) return parts[1].trim();
    }
    return value;
  }

  Future<void> _scanQr() async {
    final scanned = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const QRScannerScreen()),
    );
    if (scanned == null || !mounted) return;
    final pin = _extractPin(scanned);
    _pinController.text = pin.toUpperCase();
    await _submit();
  }

  Future<void> _submit() async {
    final pin = _pinController.text.trim().toUpperCase();
    if (pin.isEmpty) {
      setState(() => _error = AppLocalizations.of(context)!.lcJoinErrorEmptyPin);
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    final eventProvider = context.read<EventProvider>();

    // 1. Resolver la competencia por su PIN.
    GameEvent? event;
    try {
      event = await eventProvider.joinPrivateByPin(pin);
    } catch (_) {
      event = null;
    }

    if (!mounted) return;
    if (event == null) {
      setState(() {
        _isLoading = false;
        _error = AppLocalizations.of(context)!.lcJoinErrorNotFound;
      });
      return;
    }

    // 2. Inscribirse como participante ACTIVO sin aprobación de administrador.
    try {
      await eventProvider.joinPrivateEvent(event.id);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = e.toString().replaceFirst('Exception: ', '');
      });
      return;
    }

    if (!mounted) return;
    setState(() => _isLoading = false);

    // 3. Entrar directo a la competencia (sala de espera -> juego al iniciar).
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => HomeScreen(eventId: event!.id),
      ),
    );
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
                Padding(
                  padding: EdgeInsets.only(top: topPadding > 0 ? 0 : 8),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 8),
                        Icon(Icons.lock_open_rounded,
                            size: 64, color: _accent),
                        const SizedBox(height: 16),
                        Text(
                          AppLocalizations.of(context)!.lcJoinTitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Orbitron',
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: _accent,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppLocalizations.of(context)!.lcJoinSubtitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 13, color: Colors.white70),
                        ),
                        const SizedBox(height: 28),

                        _glassCard(
                          child: Column(
                            children: [
                              Text(
                                AppLocalizations.of(context)!.lcJoinEnterPinLabel,
                                style: const TextStyle(
                                    fontSize: 12,
                                    letterSpacing: 1.5,
                                    color: Colors.white60),
                              ),
                              const SizedBox(height: 14),
                              TextField(
                                controller: _pinController,
                                textAlign: TextAlign.center,
                                textCapitalization:
                                    TextCapitalization.characters,
                                maxLength: 8,
                                style: const TextStyle(
                                  fontSize: 28,
                                  letterSpacing: 8,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'[A-Za-z0-9]')),
                                  _UpperCaseTextFormatter(),
                                ],
                                decoration: InputDecoration(
                                  counterText: '',
                                  hintText: 'ABC123',
                                  hintStyle:
                                      const TextStyle(color: Colors.white30),
                                  filled: true,
                                  fillColor: Colors.black.withValues(alpha: 0.3),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                        color: Colors.white.withValues(alpha: 0.2)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                        color: _accent, width: 2),
                                  ),
                                ),
                                onSubmitted: (_) => _submit(),
                              ),
                              if (_error != null) ...[
                                const SizedBox(height: 8),
                                Text(
                                  _error!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      color: AppTheme.dangerRed, fontSize: 13),
                                ),
                              ],
                              const SizedBox(height: 18),
                              ElevatedButton(
                                onPressed: _isLoading ? null : _submit,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _accent,
                                  foregroundColor: Colors.black,
                                  minimumSize:
                                      const Size(double.infinity, 52),
                                  textStyle: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                child: _isLoading
                                    ? const SizedBox(
                                        height: 22,
                                        width: 22,
                                        child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.black),
                                      )
                                    : Text(AppLocalizations.of(context)!.lcJoinButton),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),

                        Row(
                          children: [
                            Expanded(
                                child: Divider(
                                    color: Colors.white.withValues(alpha: 0.2))),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: Text(AppLocalizations.of(context)!.lcJoinOrDivider,
                                  style: const TextStyle(color: Colors.white54)),
                            ),
                            Expanded(
                                child: Divider(
                                    color: Colors.white.withValues(alpha: 0.2))),
                          ],
                        ),
                        const SizedBox(height: 18),

                        OutlinedButton.icon(
                          onPressed: _isLoading ? null : _scanQr,
                          icon: const Icon(Icons.qr_code_scanner),
                          label: Text(AppLocalizations.of(context)!.lcJoinScanQr),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 52),
                            side: const BorderSide(color: _accent, width: 1.4),
                            foregroundColor: _accent,
                            textStyle: const TextStyle(
                                fontSize: 15, fontWeight: FontWeight.bold),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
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

  Widget _glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF0D0D0F).withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _accent.withValues(alpha: 0.35), width: 1.2),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Fuerza el texto a mayúsculas mientras se escribe.
class _UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return newValue.copyWith(text: newValue.text.toUpperCase());
  }
}
