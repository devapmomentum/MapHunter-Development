import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../../core/theme/app_theme.dart';
import '../../auth/providers/player_provider.dart';
import '../models/clue.dart';
import '../providers/event_provider.dart';
import '../../events/services/event_service.dart';
import '../../layouts/screens/home_screen.dart';

/// Vista PROPIA del usuario tras crear una competencia privada.
/// Muestra el PIN de acceso, su QR y permite exportar a PDF los QRs (acceso +
/// pistas). Es independiente del diálogo de QR del panel admin.
///
/// Estética de juego: fondo día/noche (`PlayerProvider.isDarkMode`) y
/// contenedores translúcidos (glass).
class PrivateCompetitionCreatedScreen extends StatefulWidget {
  final String eventId;
  final String pin;
  final String title;

  /// Si la competencia es online, NO se generan QRs de pistas: solo existe el
  /// QR de acceso. Los QRs de pistas son exclusivos del modo presencial
  /// (se imprimen y se colocan físicamente en cada ubicación).
  final bool isOnline;

  /// Modo de tienda: 'online' (compra directa) o 'presencial' (requiere escanear
  /// el QR de tienda). Cuando es 'presencial' se incluye un QR de tienda en el
  /// PDF para que el creador lo imprima/coloque.
  final String storeMode;

  const PrivateCompetitionCreatedScreen({
    super.key,
    required this.eventId,
    required this.pin,
    required this.title,
    required this.isOnline,
    this.storeMode = 'online',
  });

  @override
  State<PrivateCompetitionCreatedScreen> createState() =>
      _PrivateCompetitionCreatedScreenState();
}

class _PrivateCompetitionCreatedScreenState
    extends State<PrivateCompetitionCreatedScreen> {
  bool _generatingPdf = false;
  bool _entering = false;

  static const Color _accent = AppTheme.lGoldAction;

  String get _eventQrData => 'EVENT:${widget.eventId}:${widget.pin}';

  /// QR de la tienda presencial. Debe coincidir con `qrCodeData` de la tienda
  /// oficial creada para la competencia (ver EventDomainService).
  String get _storeQrData => 'STORE:${widget.eventId}:online';

  bool get _isPresentialStore => widget.storeMode == 'presencial';

  /// El creador entra a su propia competencia: se inscribe como participante
  /// activo (sin aprobación) y pasa a la sala de espera, donde podrá iniciarla.
  Future<void> _enterCompetition() async {
    setState(() => _entering = true);
    try {
      await context.read<EventProvider>().joinPrivateEvent(widget.eventId);
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => HomeScreen(eventId: widget.eventId),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _entering = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          backgroundColor: AppTheme.dangerRed,
        ),
      );
    }
  }

  Future<void> _exportPdf() async {
    setState(() => _generatingPdf = true);
    try {
      // En modo online solo se necesita el QR de acceso; las pistas se juegan
      // dentro de la app. Solo el modo presencial requiere QRs físicos de pista.
      final clues = widget.isOnline
          ? const <Clue>[]
          : await EventService(Supabase.instance.client)
              .fetchCluesForEvent(widget.eventId);

      final doc = pw.Document();
      final font = await PdfGoogleFonts.nunitoBold();

      pw.Widget qrPage(String data, String label, String sub) {
        return pw.Center(
          child: pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Text(label,
                  style: pw.TextStyle(font: font, fontSize: 26)),
              pw.SizedBox(height: 8),
              if (sub.isNotEmpty)
                pw.Text(sub,
                    style: pw.TextStyle(font: font, fontSize: 14)),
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
        build: (_) => qrPage(
            _eventQrData, widget.title, 'PIN de acceso: ${widget.pin}'),
      ));

      // Página del QR de tienda (solo si la tienda es presencial).
      if (_isPresentialStore) {
        doc.addPage(pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (_) => qrPage(
            _storeQrData,
            'Tienda de poderes',
            'Coloca este QR en el punto de venta para entrar a la tienda.',
          ),
        ));
      }

      // Una página por pista
      for (int i = 0; i < clues.length; i++) {
        final Clue c = clues[i];
        doc.addPage(pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (_) => qrPage(
            'CLUE:${widget.eventId}:${c.id}',
            'Pista ${i + 1}',
            c.title,
          ),
        ));
      }

      await Printing.sharePdf(
        bytes: await doc.save(),
        filename:
            'competencia_${widget.title.replaceAll(RegExp(r'\s+'), '_')}.pdf',
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('No se pudo generar el PDF: $e'),
              backgroundColor: AppTheme.dangerRed),
        );
      }
    } finally {
      if (mounted) setState(() => _generatingPdf = false);
    }
  }

  @override
  Widget build(BuildContext context) {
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
          Container(color: Colors.black.withOpacity(0.6)),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 12),
                  const Icon(Icons.check_circle,
                      color: AppTheme.successGreen, size: 64),
                  const SizedBox(height: 12),
                  const Text(
                    '¡COMPETENCIA CREADA!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Orbitron',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _accent,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.isOnline
                        ? 'Comparte este código para que se unan tus participantes.'
                        : (_isPresentialStore
                            ? 'Comparte el acceso, coloca los QRs de pista y el QR de tienda (incluidos en el PDF).'
                            : 'Comparte el acceso y coloca los QRs de pista en cada ubicación.'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 24),

                  // PIN destacado (glass)
                  _glassCard(
                    child: Column(
                      children: [
                        const Text('PIN DE ACCESO',
                            style: TextStyle(
                                fontSize: 12,
                                letterSpacing: 2,
                                color: Colors.white60)),
                        const SizedBox(height: 6),
                        Text(
                          widget.pin,
                          style: const TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 6,
                            color: _accent,
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () {
                            Clipboard.setData(
                                ClipboardData(text: widget.pin));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('PIN copiado')),
                            );
                          },
                          icon: const Icon(Icons.copy,
                              size: 16, color: Colors.white70),
                          label: const Text('Copiar PIN',
                              style: TextStyle(color: Colors.white70)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // QR en pantalla (sobre tarjeta blanca para contraste)
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                              color: _accent.withOpacity(0.25),
                              blurRadius: 24,
                              spreadRadius: 2),
                        ],
                      ),
                      child: QrImageView(
                        data: _eventQrData,
                        size: 210,
                        backgroundColor: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Descargar PDF
                  OutlinedButton.icon(
                    onPressed: _generatingPdf ? null : _exportPdf,
                    icon: _generatingPdf
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: _accent))
                        : const Icon(Icons.picture_as_pdf),
                    label: Text(_generatingPdf
                        ? 'Generando PDF...'
                        : (widget.isOnline
                            ? 'Descargar PDF de acceso'
                            : 'Descargar PDF de QRs')),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: _accent, width: 1.4),
                      foregroundColor: _accent,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Entrar a la competencia (el creador también juega)
                  ElevatedButton.icon(
                    onPressed: _entering ? null : _enterCompetition,
                    icon: _entering
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.black))
                        : const Icon(Icons.sports_esports),
                    label: Text(_entering
                        ? 'Entrando...'
                        : 'Entrar a la competencia'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _accent,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Finalizar (volver al inicio sin entrar todavía)
                  TextButton(
                    onPressed: () =>
                        Navigator.of(context).popUntil((r) => r.isFirst),
                    child: const Text('Finalizar más tarde',
                        style: TextStyle(color: Colors.white70)),
                  ),
                ],
              ),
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
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
          decoration: BoxDecoration(
            color: const Color(0xFF0D0D0F).withOpacity(0.55),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _accent.withOpacity(0.35), width: 1.2),
          ),
          child: child,
        ),
      ),
    );
  }
}
