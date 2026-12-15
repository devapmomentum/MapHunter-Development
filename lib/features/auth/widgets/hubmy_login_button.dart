import 'package:flutter/material.dart';

class HubmyLoginButton extends StatelessWidget {
  const HubmyLoginButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  static const Color hubmyBlack = Color(0xFF050409);
  static const Color hubmyMagenta = Color(0xFFC8137E);
  static const Color hubmyCyan = Color(0xFF1FD5DA);
  static const double borderWidth = 1.5;
  static const double cornerRadius = 12;

  final String label;
  final VoidCallback? onPressed;

  bool get isEnabled => onPressed != null;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isEnabled ? 1 : 0.5,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(cornerRadius),
          gradient: const LinearGradient(
            colors: [hubmyMagenta, hubmyCyan],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(borderWidth),
          child: Material(
            color: hubmyBlack,
            borderRadius: BorderRadius.circular(cornerRadius - borderWidth),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onPressed,
              splashColor: hubmyCyan.withValues(alpha: 0.15),
              highlightColor: hubmyMagenta.withValues(alpha: 0.10),
              child: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/hubmy_mark.png',
                      height: 18,
                      filterQuality: FilterQuality.medium,
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        label,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
