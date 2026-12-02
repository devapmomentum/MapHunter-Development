import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';

class ReturnSuccessEffect extends StatefulWidget {
  final String attackerName;
  final String? powerSlug;
  const ReturnSuccessEffect({
    super.key, 
    required this.attackerName, 
    this.powerSlug
  });

  @override
  State<ReturnSuccessEffect> createState() => _ReturnSuccessEffectState();
}

class _ReturnSuccessEffectState extends State<ReturnSuccessEffect> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    
    // Slide in from right + Fade
    _scale = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
    
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _getPowerName(BuildContext context, String? slug) {
    final l10n = AppLocalizations.of(context)!;
    if (slug == null) return "un hechizo"; // Localize this too?
    switch(slug) {
      case 'black_screen': return l10n.powerBlackScreen;
      case 'freeze': return l10n.powerFreeze;
      case 'life_steal': return l10n.powerLifeSteal;
      case 'blur_screen': return l10n.powerBlurScreen;
      case 'invisibility': return l10n.powerInvisibility;
      default: return "un hechizo";
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final powerName = _getPowerName(context, widget.powerSlug);

    // Usamos SafeArea + Align para posicionarlo "al costado" (arriba a la derecha o izquierda)
    // Sin bloquear el resto de la pantalla.
    return Positioned(
      top: 64, // Un poco abajo para no tapar headers si los hay
      right: 16,
      child: Material(
        color: Colors.transparent,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.2, 0), // Entra desde la derecha
            end: Offset.zero,
          ).animate(_scale),
          child: FadeTransition(
            opacity: _scale,
            child: Container(
              width: 280, // Ancho fijo para tarjeta compacta
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.cyanAccent.withValues(alpha: 0.5), width: 1.2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.cyanAccent.withValues(alpha: 0.15),
                    blurRadius: 12,
                    spreadRadius: 1,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.cyanAccent.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.security_rounded, color: Colors.cyanAccent, size: 18),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          l10n.reverseSuccessful,
                          style: const TextStyle(
                            color: Colors.cyanAccent,
                            fontWeight: FontWeight.w900,
                            fontSize: 13,
                            letterSpacing: 1.1,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.returnedAttackTo(powerName, widget.attackerName),
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      height: 1.4,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l10n.keepPlaying,
                    style: const TextStyle(
                      color: Colors.greenAccent,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
