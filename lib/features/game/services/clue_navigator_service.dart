import 'dart:async';
import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/clue.dart';
import '../screens/qr_scanner_screen.dart';
import '../screens/puzzle_screen.dart';
import '../screens/clue_finder_screen.dart';
import '../../mall/screens/mall_screen.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/page_transitions.dart';
import '../../../core/providers/app_mode_provider.dart';
import '../providers/game_provider.dart';
import '../providers/event_provider.dart';

/// Service for handling clue navigation based on clue type AND app mode.
/// 
/// Navigation logic:
/// - **ONLINE mode**: All clues go directly to PuzzleScreen (minigame).
/// - **PRESENCIAL mode**: ALL clues require QR scan first, then navigate to puzzle.
class ClueNavigatorService {
  static const String _minigameCooldownKey =
      'minigame_cooldown_until_ms';
  
  /// Navigate to the appropriate screen for a clue.
  /// 
  /// This method considers BOTH:
  /// 1. The app mode (online vs presencial from AppModeProvider)
  /// 2. The clue type (OnlineClue vs PhysicalClue)
  static void navigateToClue(BuildContext context, Clue clue) async {
    final remaining = await _getMinigameCooldownRemainingSeconds();
    if (remaining > 0) {
      await _showMinigameCooldownDialog(context, remaining);
      return;
    }

    // Get the app mode - this is the USER's selected mode, not the clue data
    final appMode = Provider.of<AppModeProvider>(context, listen: false);
    final isOnlineMode = appMode.isOnlineMode;
    
    debugPrint('[ClueNavigator] ====================================');
    debugPrint('[ClueNavigator] Navigating to clue: ${clue.getLocalizedTitle("en")}');
    debugPrint('[ClueNavigator] App Mode: ${isOnlineMode ? "ONLINE" : "PRESENCIAL"}');
    debugPrint('[ClueNavigator] Clue Type: ${clue.runtimeType} (${clue.type})');
    debugPrint('[ClueNavigator] ====================================');

    // === ONLINE CLUE OR ONLINE MODE ===
    // If the clue itself is online, or the user is in online mode,
    // we skip the physical search/QR validation and go straight to the puzzle.
    if (isOnlineMode || clue is OnlineClue) {
      _navigateDirectlyToPuzzle(context, clue);
      return;
    }

    // === ONLINE EVENT TYPE SAFETY ===
    // Special Case: If the event itself is marked as 'online' in EventProvider,
    // we should also bypass physical validation even if the user is in presencial mode.
    try {
      final gameProvider = Provider.of<GameProvider>(context, listen: false);
      final currentEventId = gameProvider.currentEventId;
      if (currentEventId != null) {
        // We use the event list from EventProvider which should be populated in HomeScreen
        final eventProvider = Provider.of<EventProvider>(context, listen: false);
        final event = eventProvider.events.firstWhere(
          (e) => e.id == currentEventId,
          orElse: () => throw Exception('Event not found'),
        );
        
        if (event.type == 'online') {
          debugPrint('[ClueNavigator] Detected ONLINE EVENT - bypassing validation for clue ${clue.id}');
          _navigateDirectlyToPuzzle(context, clue);
          return;
        }
      }
    } catch (e) {
      debugPrint('[ClueNavigator] Could not determine event type: $e');
    }

    // === PRESENCIAL MODE ===
    // In presencial mode, ALL clues need QR validation FIRST.
    // After successful QR scan, navigate to the puzzle.
    await _navigateWithQRValidation(context, clue);
  }

  /// Navigate directly to the puzzle (used in ONLINE mode).
  static void _navigateDirectlyToPuzzle(BuildContext context, Clue clue) {
    try {
      debugPrint('[ClueNavigator] Direct navigation to PuzzleScreen (ONLINE mode)');
      
      // If it's a minigame type, has a riddle, or is explicitly an OnlineClue,
      // navigate directly to the PuzzleScreen.
      final isMinigameType = clue.type == ClueType.minigame;
      final hasRiddle = clue.riddleAnswer != null && clue.riddleAnswer!.isNotEmpty;

      if (isMinigameType || hasRiddle || clue is OnlineClue) {
        Navigator.push(
          context,
          SmoothPageRoute(builder: (_) => PuzzleScreen(clue: clue)),
        );
        return;
      }
      
      // Fallback for PhysicalClue with NO playable content in online mode
      debugPrint('[ClueNavigator] WARNING: PhysicalClue with no playable content in online mode');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.physicalPresenceRequired),
          backgroundColor: AppTheme.dangerRed,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.minigameLoadError(e.toString())),
          backgroundColor: AppTheme.dangerRed,
        ),
      );
    }
  }

  static Future<int> _getMinigameCooldownRemainingSeconds() async {
    final prefs = await SharedPreferences.getInstance();
    final until = prefs.getInt(_minigameCooldownKey) ?? 0;
    final now = DateTime.now().millisecondsSinceEpoch;
    final remainingMs = until - now;
    if (remainingMs <= 0) return 0;
    return (remainingMs / 1000).ceil();
  }

  static Future<void> _showMinigameCooldownDialog(
    BuildContext context,
    int seconds,
  ) async {
    int remaining = seconds;
    Timer? timer;
    bool started = false;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) {
          if (!started) {
            started = true;
            timer = Timer.periodic(const Duration(seconds: 1), (t) {
              if (remaining <= 1) {
                t.cancel();
                if (dialogContext.mounted) {
                  Navigator.of(dialogContext).pop();
                }
                return;
              }
              if (dialogContext.mounted) {
                setState(() {
                  remaining -= 1;
                });
              }
            });
          }

          return AlertDialog(
            backgroundColor: const Color(0xFF1A1A1D),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Colors.orange, width: 1.5),
            ),
            title: Text(
              AppLocalizations.of(context)!.cooldownActiveTitle,
              style: const TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
            content: Text(
              AppLocalizations.of(context)!.waitCooldownDesc(remaining.toString()),
              style: const TextStyle(color: Colors.white70),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: Text(
                  AppLocalizations.of(context)!.understood,
                  style: const TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ).whenComplete(() {
      timer?.cancel();
    });
  }

  /// Navigate with QR validation first (used in PRESENCIAL mode).
  /// Shows "Thermometer"/Hot-Cold screen -> QR Scanner -> Unlocks -> Navigates.
  static Future<void> _navigateWithQRValidation(BuildContext context, Clue clue) async {
    debugPrint('[ClueNavigator] Location Search & QR Validation required (PRESENCIAL mode)');
    
    // 1. Go to Finder Screen (Thermometer)
    // This screen handles the "Search -> Hot/Cold -> Scan Button" flow internally.
    // It returns 'true' if the scan was successful and validated.
    final bool? success = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ClueFinderScreen(clue: clue),
      ),
    );
    
    // If user backed out or didn't complete the scan
    if (success != true) {
      debugPrint('[ClueNavigator] Search/Scan sequence cancelled or failed');
      return;
    }
    
    // 2. Unlock logic (Scan was successful inside ClueFinderScreen)
    debugPrint('[ClueNavigator] QR validated via ClueFinder! Unlocking clue...');
    
    // Unlock the clue in GameProvider
    if (context.mounted) {
      final gameProvider = Provider.of<GameProvider>(context, listen: false);
      gameProvider.unlockClue(clue.id);
    }
    
    // 3. Navigate to the actual content (Puzzle/Interaction)
    if (context.mounted) {
      // OR it's a minigame type, OR it has a riddle, navigate to PuzzleScreen.
      final isMinigameType = clue.type == ClueType.minigame;
      final hasRiddle = clue.riddleAnswer != null && clue.riddleAnswer!.isNotEmpty;

      if (isMinigameType || hasRiddle) {
        Navigator.push(
          context,
          SmoothPageRoute(builder: (_) => PuzzleScreen(clue: clue)),
        );
      } else if (clue is PhysicalClue) {
        // For physical clues without any minigame/puzzle (pure QR scan/NPC)
        _handlePhysicalClueAfterQR(context, clue);
      }
    }
  }
  
  /// Handle physical clue navigation after QR validation.
  static void _handlePhysicalClueAfterQR(BuildContext context, PhysicalClue clue) {
    switch (clue.type) {
      case ClueType.npcInteraction:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const MallScreen()),
        );
        break;
      case ClueType.qrScan:
      case ClueType.geolocation:
        // Already handled - If it got here it is marked as complete
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.clueCompletedMsg),
            backgroundColor: AppTheme.successGreen,
          ),
        );
        break;
      default:
        debugPrint('[ClueNavigator] Unknown PhysicalClue type: ${clue.type}');
        break;
    }
  }
  
  /// Validate QR code against expected clue ID.
  static bool _validateQRCode(String scannedCode, String clueId) {
    // Developer bypass
    if (scannedCode == 'DEV_SKIP_CODE') {
      debugPrint('[ClueNavigator] Developer bypass accepted');
      return true;
    }
    
    // Direct match with CLUE: prefix
    if (scannedCode.startsWith('CLUE:')) {
      final parts = scannedCode.split(':');
      if (parts.length >= 2) {
        return parts[1] == clueId || scannedCode.contains(clueId);
      }
    }
    
    // Direct ID match
    if (scannedCode == clueId) {
      return true;
    }
    
    // Contains the clue ID somewhere
    if (scannedCode.contains(clueId)) {
      return true;
    }
    
    return false;
  }
}

