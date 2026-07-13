import 'package:flutter/material.dart';

/// Ruta de página con una transición suave (fundido + leve desplazamiento
/// vertical) simétrica en ida y vuelta.
///
/// Sustituye a [MaterialPageRoute] cuando el corte brusco del slide por
/// defecto de Android se nota demasiado al retroceder, sobre todo entre
/// pantallas con fondos de pantalla completa distintos.
class SmoothPageRoute<T> extends PageRouteBuilder<T> {
  SmoothPageRoute({
    required this.builder,
    RouteSettings? settings,
    Duration duration = const Duration(milliseconds: 380),
  }) : super(
          settings: settings,
          transitionDuration: duration,
          reverseTransitionDuration: duration,
          pageBuilder: (context, animation, secondaryAnimation) =>
              builder(context),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            // easeOutCubic al entrar, easeInCubic al salir: el retroceso
            // desacelera de forma progresiva en vez de "cortar".
            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
              reverseCurve: Curves.easeInCubic,
            );
            return FadeTransition(
              opacity: curved,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.03),
                  end: Offset.zero,
                ).animate(curved),
                child: child,
              ),
            );
          },
        );

  final WidgetBuilder builder;
}
