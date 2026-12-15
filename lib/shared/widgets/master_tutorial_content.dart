import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../features/auth/providers/player_provider.dart' as import_player;
import 'cyber_tutorial_overlay.dart';
import 'coin_image.dart';

class MasterTutorialContent {
  static List<TutorialStep> getStepsForSection(String section, BuildContext context) {
    switch (section) {
      case 'HOME':
        return [
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialWelcomeTitle,
            description: AppLocalizations.of(context)!.tutorialWelcomeDesc,
            icon: Icons.security,
            visual: _buildWelcomeVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialBaseTitle,
            description: AppLocalizations.of(context)!.tutorialBaseDesc,
            icon: Icons.home,
            visual: _buildHomeVisual(context),
          ),
        ];
      case 'CLUES':
        return [
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialCluesTitle,
            description: AppLocalizations.of(context)!.tutorialCluesDesc,
            icon: Icons.map,
            visual: _buildMapVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialRaceTitle,
            description: AppLocalizations.of(context)!.tutorialRaceDesc,
            icon: Icons.speed,
            visual: _buildRaceVisual(context),
          ),
        ];
      case 'INVENTORY':
        return [
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialShopTitle,
            description: AppLocalizations.of(context)!.tutorialShopDesc,
            icon: Icons.shopping_cart,
            visual: _buildShopVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialArsenalTitle,
            description: AppLocalizations.of(context)!.tutorialArsenalDesc,
            icon: Icons.inventory_2,
            visual: _buildArsenalVisual(context),
          ),
        ];
      case 'PUZZLE':
        return [
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialHackTitle,
            description: AppLocalizations.of(context)!.tutorialHackDesc,
            icon: Icons.videogame_asset,
            visual: _buildMinigameVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialDangerTitle,
            description: AppLocalizations.of(context)!.tutorialDangerDesc,
            icon: Icons.warning_amber_rounded,
            visual: _buildWarningVisual(context),
          ),
        ];
      case 'RANKING':
        return [
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialRankingTitle,
            description: AppLocalizations.of(context)!.tutorialRankingDesc,
            icon: Icons.leaderboard,
            visual: _buildRankingVisual(context),
          ),
        ];
      case 'SCENARIOS':
        return [
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialScenariosTitle,
            description: AppLocalizations.of(context)!.tutorialScenariosDesc,
            icon: Icons.event,
            visual: _buildScenariosVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialEventStatusTitle,
            description: AppLocalizations.of(context)!.tutorialEventStatusDesc,
            icon: Icons.calendar_today,
            visual: _buildEventStatusVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialGeoTitle,
            description: AppLocalizations.of(context)!.tutorialGeoDesc,
            icon: Icons.location_on,
            visual: _buildGeoLocationVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialFrozenTitle,
            description: AppLocalizations.of(context)!.tutorialFrozenDesc,
            icon: Icons.ac_unit,
            visual: _buildFrozenVisual(context),
          ),
        ];
      case 'MODE_SELECTOR':
        return [
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialModeTitle,
            description: AppLocalizations.of(context)!.tutorialModeDesc,
            icon: Icons.grid_view,
            visual: _buildModeSelectorVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialPresentialTitle,
            description: AppLocalizations.of(context)!.tutorialPresentialDesc,
            icon: Icons.near_me,
            visual: _buildPresentialModeVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialOnlineTitle,
            description: AppLocalizations.of(context)!.tutorialOnlineDesc,
            icon: Icons.wifi,
            visual: _buildOnlineModeVisual(context),
          ),
        ];
      case 'CODE_FINDER':
        return [
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialHotColdTitle,
            description: AppLocalizations.of(context)!.tutorialHotColdDesc,
            icon: Icons.thermostat,
            visual: _buildHotColdVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialNavigationTitle,
            description: AppLocalizations.of(context)!.tutorialNavigationDesc,
            icon: Icons.navigation,
            visual: _buildNavigationVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialInZoneTitle,
            description: AppLocalizations.of(context)!.tutorialInZoneDesc,
            icon: Icons.qr_code_scanner,
            visual: _buildInZoneVisual(context),
          ),
        ];
      case 'CLUE_SCANNER':
        return [
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialClueScannerTitle,
            description: AppLocalizations.of(context)!.tutorialClueScannerDesc,
            icon: Icons.map,
            visual: _buildClueMapVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialLlegasteTitle,
            description: AppLocalizations.of(context)!.tutorialLlegasteDesc,
            icon: Icons.qr_code_2,
            visual: _buildScanButtonVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialChallengeTitle,
            description: AppLocalizations.of(context)!.tutorialChallengeDesc,
            icon: Icons.videogame_asset,
            visual: _buildChallengeVisual(context),
          ),
        ];
      case 'SPECTATOR':
        return [
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialSpectatorTitle,
            description: AppLocalizations.of(context)!.tutorialSpectatorDesc,
            icon: Icons.visibility,
            visual: _buildSpectatorWelcomeVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialBettingTitle,
            description: AppLocalizations.of(context)!.tutorialBettingDesc,
            icon: Icons.savings_rounded,
            visual: _buildSpectatorBettingVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialSabotageTitle,
            description: AppLocalizations.of(context)!.tutorialSabotageDesc,
            icon: Icons.bolt,
            visual: _buildSpectatorShopVisual(context),
          ),
          TutorialStep(
            title: AppLocalizations.of(context)!.tutorialPodioTitle,
            description: AppLocalizations.of(context)!.tutorialPodioDesc,
            icon: Icons.emoji_events,
            visual: _buildSpectatorRankingVisual(context),
          ),
        ];
      default:
        return [];
    }
  }

  // Visual builders unchanged or adjusted to focus on gameplay
  static Widget _buildWelcomeVisual(BuildContext context) {
    // Intentar obtener el avatar del usuario actual desde el Provider
    String? avatarId;
    try {
      final playerProvider = Provider.of<import_player.PlayerProvider>(context, listen: false);
      avatarId = playerProvider.currentPlayer?.avatarId;
    } catch (e) {
      debugPrint("MasterTutorialContent: Error fetching player provider: $e");
    }

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.black, AppTheme.primaryPurple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Aura de fondo
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.accentGold.withValues(alpha: 0.2),
                  blurRadius: 40,
                  spreadRadius: 10,
                ),
              ],
            ),
          ),
          // Avatar o Icono por defecto
          if (avatarId != null && avatarId.isNotEmpty)
            Image.asset(
              'assets/images/avatars/$avatarId.png',
              height: 140,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.person,
                color: AppTheme.accentGold,
                size: 80,
              ),
            )
          else
            const Icon(
              Icons.qr_code_scanner,
              color: AppTheme.accentGold,
              size: 80,
            ),
          Positioned(
            bottom: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.accentGold.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.accentGold.withValues(alpha: 0.3)),
              ),
              child: Text(
                AppLocalizations.of(context)!.identityConfirmed,
                style: const TextStyle(
                  color: AppTheme.accentGold,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildHomeVisual(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(child: _buildMiniTab(Icons.map, AppLocalizations.of(context)!.pistas, true)),
          Expanded(child: _buildMiniTab(Icons.inventory_2, AppLocalizations.of(context)!.items, false)),
          Expanded(child: _buildMiniTab(Icons.leaderboard, AppLocalizations.of(context)!.rank, false)),
        ],
      ),
    );
  }

  static Widget _buildMiniTab(IconData icon, String label, bool active) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: active ? AppTheme.accentGold : Colors.white24, size: 30),
        const SizedBox(height: 5),
        Text(label, style: TextStyle(color: active ? AppTheme.accentGold : Colors.white24, fontSize: 8)),
        if (active) Container(margin: const EdgeInsets.only(top: 4), width: 20, height: 2, color: AppTheme.accentGold),
      ],
    );
  }

  static Widget _buildMapVisual(BuildContext context) {
    return Container(
      color: const Color(0xFF020617),
      child: Stack(
        children: [
          CustomPaint(painter: GridPainter(), size: Size.infinite),
          const Positioned(top: 40, left: 60, child: Icon(Icons.location_on, color: Colors.redAccent, size: 24)),
          const Positioned(bottom: 60, right: 80, child: Icon(Icons.location_on, color: AppTheme.accentGold, size: 30)),
          const Center(child: Icon(Icons.navigation, color: Colors.blueAccent, size: 20)),
        ],
      ),
    );
  }

  static Widget _buildRaceVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: AppTheme.cardBg,
      child: Column(
        children: [
          Text(AppLocalizations.of(context)!.racePosition, style: const TextStyle(color: Colors.white30, fontSize: 10)),
          const SizedBox(height: 15),
          Row(
            children: [
              const Icon(Icons.person, color: Colors.blueAccent),
              Expanded(child: Container(height: 2, color: Colors.white10)),
              const Icon(Icons.person, color: AppTheme.accentGold),
              Expanded(child: Container(height: 2, color: Colors.white10)),
              const Icon(Icons.flag, color: Colors.green),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _buildShopVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: const Color(0xFF1A1A1D),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppLocalizations.of(context)!.shop, style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 12)),
              const CoinImage(size: 14),
            ],
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildMiniItem(Icons.shield, "500"),
              _buildMiniItem(Icons.bolt, "300"),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _buildArsenalVisual(BuildContext context) {
    return Center(
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          border: Border.all(color: AppTheme.primaryPurple, width: 2),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: AppTheme.primaryPurple.withValues(alpha: 0.5), blurRadius: 10)],
        ),
        child: const Icon(Icons.shield, color: Colors.blueAccent, size: 40),
      ),
    );
  }

  static Widget _buildMinigameVisual(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) => Container(
            width: 30, height: 40, margin: const EdgeInsets.all(5),
            decoration: BoxDecoration(border: Border.all(color: AppTheme.accentGold), borderRadius: BorderRadius.circular(5)),
            child: const Center(child: Text("?", style: TextStyle(color: Colors.white))),
          )),
        ),
      ),
    );
  }

  static Widget _buildWarningVisual(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.favorite_border, color: AppTheme.dangerRed, size: 60),
          const SizedBox(height: 10),
          Text(AppLocalizations.of(context)!.oneLifeRemaining, style: const TextStyle(color: AppTheme.dangerRed, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  static Widget _buildRankingVisual(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: List.generate(3, (i) => Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Row(
            children: [
              Text("#${i+1}", style: const TextStyle(color: AppTheme.accentGold)),
              const SizedBox(width: 15),
              Container(width: 100, height: 10, decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(5))),
              const Spacer(),
              Container(width: 30, height: 10, decoration: BoxDecoration(color: AppTheme.secondaryPink.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(5))),
            ],
          ),
        )),
      ),
    );
  }

  // New visual builders for SCENARIOS
  static Widget _buildScenariosVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: const Color(0xFF0A0E27),
      child: Column(
        children: [
          _buildMiniEventCard("Carrera Asthoria", AppLocalizations.of(context)!.active, Colors.green),
          const SizedBox(height: 8),
          _buildMiniEventCard("Noche de Hackeo", AppLocalizations.of(context)!.pending, Colors.orange),
        ],
      ),
    );
  }

  static Widget _buildMiniEventCard(String title, String status, Color statusColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.primaryPurple, width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(Icons.event, color: AppTheme.accentGold, size: 20),
          const SizedBox(width: 10),
          Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontSize: 10))),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: statusColor, width: 1),
            ),
            child: Text(status, style: TextStyle(color: statusColor, fontSize: 8)),
          ),
        ],
      ),
    );
  }

  static Widget _buildEventStatusVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      color: Colors.black,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(child: _buildStatusBadge(AppLocalizations.of(context)!.active, Colors.green)),
          Expanded(child: _buildStatusBadge(AppLocalizations.of(context)!.pending, Colors.orange)),
          Expanded(child: _buildStatusBadge(AppLocalizations.of(context)!.completed, Colors.grey)),
        ],
      ),
    );
  }

  static Widget _buildStatusBadge(String label, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.2),
            border: Border.all(color: color, width: 2),
          ),
          child: Icon(Icons.circle, color: color, size: 12),
        ),
        const SizedBox(height: 5),
        Text(label, style: TextStyle(color: color, fontSize: 8)),
      ],
    );
  }

  static Widget _buildGeoLocationVisual(BuildContext context) {
    return Container(
      color: const Color(0xFF020617),
      child: Stack(
        children: [
          CustomPaint(painter: GridPainter(), size: Size.infinite),
          const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.my_location, color: Colors.blueAccent, size: 40),
                SizedBox(height: 20),
                Icon(Icons.location_on, color: AppTheme.accentGold, size: 30),
                SizedBox(height: 5),
                Text("500m", style: TextStyle(color: Colors.white70, fontSize: 10)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildFrozenVisual(BuildContext context) {
    return Center(
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blueAccent, width: 2),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(Icons.event, color: Colors.white24, size: 50),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Colors.black54,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.lock, color: Colors.blueAccent, size: 30),
            ),
          ],
        ),
      ),
    );
  }

  // New visual builders for MODE_SELECTOR
  static Widget _buildModeSelectorVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: const Color(0xFF1A1A1D),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildModeCard(Icons.near_me, AppLocalizations.of(context)!.presencial),
          _buildModeCard(Icons.wifi, AppLocalizations.of(context)!.online),
        ],
      ),
    );
  }

  static Widget _buildModeCard(IconData icon, String label) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primaryPurple, AppTheme.secondaryPink],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: AppTheme.primaryPurple.withValues(alpha: 0.3), blurRadius: 10),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 30),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 8)),
        ],
      ),
    );
  }

  static Widget _buildPresentialModeVisual(BuildContext context) {
    return Container(
      color: Colors.black,
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.location_searching, color: AppTheme.accentGold, size: 50),
            SizedBox(height: 10),
            Icon(Icons.qr_code_scanner, color: Colors.white70, size: 40),
          ],
        ),
      ),
    );
  }

  static Widget _buildOnlineModeVisual(BuildContext context) {
    return Container(
      color: const Color(0xFF0A0E27),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.computer, color: AppTheme.secondaryPink, size: 50),
            SizedBox(height: 10),
            Icon(Icons.videogame_asset, color: Colors.white70, size: 40),
          ],
        ),
      ),
    );
  }

  // Visual builders for CODE_FINDER
  static Widget _buildHotColdVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: const Color(0xFF0A0E27),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.thermostat, color: Colors.orange, size: 60),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.orange, width: 2),
            ),
            child: Text(
              AppLocalizations.of(context)!.tibio,
              style: TextStyle(
                color: Colors.orange,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "150m del objetivo",
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ],
      ),
    );
  }

  static Widget _buildNavigationVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      color: Colors.black,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildDistanceBadge(AppLocalizations.of(context)!.congelado, Colors.cyanAccent, "500m+"),
          _buildDistanceBadge(AppLocalizations.of(context)!.frio, Colors.blue, "200m+"),
          _buildDistanceBadge(AppLocalizations.of(context)!.tibio, Colors.orange, "50m+"),
          _buildDistanceBadge(AppLocalizations.of(context)!.caliente, Colors.red, "10m+"),
          _buildDistanceBadge(AppLocalizations.of(context)!.aquiEsta, AppTheme.successGreen, "0m"),
        ],
      ),
    );
  }

  static Widget _buildDistanceBadge(String label, Color color, String distance) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 11),
            ),
          ),
          Text(
            distance,
            style: const TextStyle(color: Colors.white38, fontSize: 10),
          ),
        ],
      ),
    );
  }

  static Widget _buildInZoneVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: const Color(0xFF020617),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.cardBg,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: AppTheme.accentGold, width: 2),
            boxShadow: [
              BoxShadow(
                color: AppTheme.accentGold.withValues(alpha: 0.3),
                blurRadius: 15,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppLocalizations.of(context)!.aquiEsta,
                style: const TextStyle(
                  color: AppTheme.successGreen,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 10),
              const Icon(Icons.qr_code_2, color: AppTheme.accentGold, size: 40),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.accentGold,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  AppLocalizations.of(context)!.escanearAhora,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Visual builders for CLUE_SCANNER
  static Widget _buildClueMapVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: const Color(0xFF020617),
      child: Stack(
        children: [
          CustomPaint(painter: GridPainter(), size: Size.infinite),
          Positioned(
            top: 30,
            left: 40,
            child: _buildMapPin(Colors.green, AppLocalizations.of(context)!.completed),
          ),
          Positioned(
            bottom: 50,
            right: 60,
            child: _buildMapPin(AppTheme.accentGold, AppLocalizations.of(context)!.actual),
          ),
          const Center(
            child: Icon(Icons.my_location, color: Colors.blueAccent, size: 30),
          ),
        ],
      ),
    );
  }

  static Widget _buildMapPin(Color color, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.location_on, color: color, size: 30),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            label,
            style: TextStyle(color: color, fontSize: 6, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  static Widget _buildScanButtonVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(30),
      color: const Color(0xFF1A1A1D),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppLocalizations.of(context)!.aquiEsta,
              style: const TextStyle(
                color: AppTheme.successGreen,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: AppTheme.accentGold,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.accentGold.withValues(alpha: 0.4),
                    blurRadius: 15,
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.qr_code, color: Colors.black, size: 20),
                  SizedBox(width: 8),
                  Text(
                    AppLocalizations.of(context)!.escanearCodigo,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildChallengeVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.black,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.videogame_asset, color: AppTheme.secondaryPink, size: 60),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.accentGold, width: 2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppLocalizations.of(context)!.minijuego,
                  style: const TextStyle(
                    color: AppTheme.accentGold,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.favorite, color: Colors.red, size: 16),
                    SizedBox(width: 5),
                    Icon(Icons.favorite, color: Colors.red, size: 16),
                    SizedBox(width: 5),
                    Icon(Icons.favorite_border, color: Colors.white24, size: 16),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildSpectatorWelcomeVisual(BuildContext context) {
    return Container(
      color: const Color(0xFF0D0D14),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.visibility, color: Colors.blueAccent, size: 60),
            SizedBox(height: 15),
            Text(AppLocalizations.of(context)!.vigilanciaActiva, style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, letterSpacing: 2)),
          ],
        ),
      ),
    );
  }

  static Widget _buildSpectatorBettingVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF150826), Color(0xFF2A0D4E)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppLocalizations.of(context)!.poteTotal, style: const TextStyle(color: Colors.white70, fontSize: 12)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("15,000 ", style: TextStyle(color: AppTheme.accentGold, fontSize: 32, fontWeight: FontWeight.bold, fontFamily: 'Orbitron')),
                const CoinImage(size: 32),
              ],
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.accentGold,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(AppLocalizations.of(context)!.apostarAhora, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 10)),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildSpectatorShopVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: const Color(0xFF0D0D14),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildMiniShopItem(Icons.ac_unit, AppLocalizations.of(context)!.congelar),
              _buildMiniShopItem(Icons.blur_on, AppLocalizations.of(context)!.difuminar),
            ],
          ),
          const SizedBox(height: 20),
          Text(AppLocalizations.of(context)!.saboteaRivales, style: const TextStyle(color: AppTheme.secondaryPink, fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  static Widget _buildMiniShopItem(IconData icon, String name) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppTheme.secondaryPink.withValues(alpha: 0.1),
        border: Border.all(color: AppTheme.secondaryPink.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppTheme.secondaryPink, size: 30),
          const SizedBox(height: 5),
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 8)),
        ],
      ),
    );
  }

  static Widget _buildSpectatorRankingVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.black,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _buildMiniPodium(70, Colors.grey, "2"),
          _buildMiniPodium(100, AppTheme.accentGold, "1"),
          _buildMiniPodium(50, const Color(0xFFCD7F32), "3"),
        ],
      ),
    );
  }

  static Widget _buildMiniPodium(double height, Color color, String rank) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.person, color: color),
        const SizedBox(height: 5),
        Container(
          width: 40,
          height: height,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.3),
            border: Border.all(color: color, width: 2),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
          ),
          child: Center(child: Text(rank, style: TextStyle(color: color, fontWeight: FontWeight.bold))),
        ),
      ],
    );
  }

  static Widget _buildMiniItem(IconData icon, String price) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 30),
        const SizedBox(height: 5),
        Text("$price CR", style: const TextStyle(color: AppTheme.accentGold, fontSize: 8)),
      ],
    );
  }
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.05)..strokeWidth = 1;
    for (double i = 0; i < size.width; i += 20) { canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint); }
    for (double i = 0; i < size.height; i += 20) { canvas.drawLine(Offset(0, i), Offset(size.width, i), paint); }
  }
  @override bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
