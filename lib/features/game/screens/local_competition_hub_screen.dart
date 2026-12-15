import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/page_transitions.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/providers/player_provider.dart';
import 'create_private_competition_screen.dart';
import 'join_private_competition_screen.dart';
import 'my_private_competitions_screen.dart';

/// Hub del "MODO LOCAL". Ofrece dos caminos para una competencia privada:
///   * Crear una nueva competencia privada (cualquier usuario).
///   * Unirse a una existente mediante PIN o QR.
class LocalCompetitionHubScreen extends StatelessWidget {
  const LocalCompetitionHubScreen({super.key});

  static const Color _accent = Color(0xFF9D4EDD); // Morado Cyber

  void _openCreate(BuildContext context) {
    Navigator.push(
      context,
      SmoothPageRoute(
        builder: (_) => const CreatePrivateCompetitionScreen(),
      ),
    );
  }

  void _openJoin(BuildContext context) {
    Navigator.push(
      context,
      SmoothPageRoute(
        builder: (_) => const JoinPrivateCompetitionScreen(),
      ),
    );
  }

  void _openMine(BuildContext context) {
    Navigator.push(
      context,
      SmoothPageRoute(
        builder: (_) => const MyPrivateCompetitionsScreen(),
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
          Container(color: Colors.black.withValues(alpha: 0.55)),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                  top: topPadding + 8, left: 20, right: 20, bottom: 20),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  const Spacer(flex: 1),
                  Icon(Icons.groups_outlined, size: 64, color: _accent),
                  const SizedBox(height: 16),
                  Text(
                    AppLocalizations.of(context)!.lcHubTitle,
                    style: const TextStyle(
                      fontFamily: 'Orbitron',
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: _accent,
                      letterSpacing: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppLocalizations.of(context)!.lcHubSubtitle,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                  const Spacer(flex: 1),
                  _buildOptionCard(
                    title: AppLocalizations.of(context)!.lcHubCreateTitle,
                    description: AppLocalizations.of(context)!.lcHubCreateDescription,
                    icon: Icons.add_circle_outline,
                    color: AppTheme.lGoldAction,
                    onTap: () => _openCreate(context),
                  ),
                  const SizedBox(height: 16),
                  _buildOptionCard(
                    title: AppLocalizations.of(context)!.lcHubJoinTitle,
                    description: AppLocalizations.of(context)!.lcHubJoinDescription,
                    icon: Icons.login_rounded,
                    color: const Color(0xFF00F0FF),
                    onTap: () => _openJoin(context),
                  ),
                  const SizedBox(height: 16),
                  _buildOptionCard(
                    title: AppLocalizations.of(context)!.lcHubMineTitle,
                    description: AppLocalizations.of(context)!.lcHubMineDescription,
                    icon: Icons.emoji_events_outlined,
                    color: _accent,
                    onTap: () => _openMine(context),
                  ),
                  const Spacer(flex: 2),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionCard({
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        onTap();
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            decoration: BoxDecoration(
              color: const Color(0xFF0D0D0F).withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: color.withValues(alpha: 0.6), width: 1.5),
              boxShadow: [
                BoxShadow(
                    color: color.withValues(alpha: 0.08),
                    blurRadius: 20,
                    spreadRadius: 0),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.withValues(alpha: 0.1),
                    border: Border.all(color: color.withValues(alpha: 0.3)),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontFamily: 'Orbitron',
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: color,
                          letterSpacing: 1.0,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        description,
                        style: const TextStyle(
                            fontSize: 12, color: Colors.white70, height: 1.4),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Icon(Icons.arrow_forward_ios,
                      color: color.withValues(alpha: 0.5), size: 14),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
