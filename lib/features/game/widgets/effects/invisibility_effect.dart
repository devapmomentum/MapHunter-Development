import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';
import 'effect_timer.dart';

class InvisibilityEffect extends StatelessWidget {
  final DateTime? expiresAt;
  const InvisibilityEffect({super.key, this.expiresAt});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final overlay = Color.alphaBlend(
      Colors.black.withValues(alpha: 0.22),
      primary.withValues(alpha: 0.16),
    );

    // [FIX] IgnorePointer debe envolver TODO el widget para que los toques pasen
    return IgnorePointer(
      child: Material(
        color: Colors.transparent,
        child: Stack(
          children: [
            Container(color: overlay),
            Positioned(
              top: MediaQuery.of(context).padding.top + 12,
              left: 0,
              right: 0,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.visibility_off_outlined,
                            size: 14,
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            AppLocalizations.of(context)!.invisibilityMode,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (expiresAt != null) ...[
                      const SizedBox(height: 12),
                      EffectTimer(expiresAt: expiresAt!),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
