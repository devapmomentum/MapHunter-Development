import 'package:flutter/material.dart';

class RetryableErrorView extends StatelessWidget {
  final bool isEnglish;

  const RetryableErrorView({super.key, required this.isEnglish});

  void _rebuildFailedWidget(BuildContext context) {
    context.visitAncestorElements((failedElement) {
      failedElement.markNeedsBuild();
      return false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final String title = isEnglish ? 'UPS! SOMETHING FAILED' : '¡UPS! ALGO FALLÓ';
    final String subtitle = isEnglish ? 'ANOMALY DETECTED' : 'ANOMALÍA DETECTADA';
    final String buttonText = isEnglish ? 'RETRY' : 'REINTENTAR';

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF0D0D0F),
        body: Center(
          child: Container(
            padding: const EdgeInsets.all(32),
            margin: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              color: const Color(0xFF151517),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFFECB00), width: 2),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFECB00).withValues(alpha: 0.15),
                  blurRadius: 30,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.bolt_rounded,
                    color: Color(0xFFFECB00), size: 60),
                const SizedBox(height: 24),
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Orbitron',
                    fontSize: 22,
                    color: Color(0xFFFECB00),
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    letterSpacing: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () => _rebuildFailedWidget(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFECB00),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    buttonText,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
