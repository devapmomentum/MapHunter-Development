import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/player_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../layouts/screens/home_screen.dart';
import '../../../shared/widgets/animated_cyber_background.dart';
import '../../../l10n/app_localizations.dart';

class StoryScreen extends StatefulWidget {
  final String eventId;

  const StoryScreen({super.key, required this.eventId});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> with TickerProviderStateMixin {
  int _currentLine = 0;
  bool _isFinished = false;

  List<String> get _lines {
    final l10n = AppLocalizations.of(context)!;
    return [
      l10n.storyLine1,
      l10n.storyLine2,
      l10n.storyLine3,
      l10n.storyLine4,
      l10n.storyLine5,
      l10n.storyLine6,
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      body: AnimatedCyberBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 1000),
                  child: Text(
                    _lines[_currentLine],
                    key: ValueKey<int>(_currentLine),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w300,
                      fontStyle: FontStyle.italic,
                      height: 1.5,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                const Spacer(),
                if (!_isFinished)
                  TextButton(
                    onPressed: () {
                      final lines = _lines;
                      if (_currentLine < lines.length - 1) {
                        setState(() {
                          _currentLine++;
                          if (_currentLine == lines.length - 1) {
                            _isFinished = true;
                          }
                        });
                      }
                    },
                    child: Text(AppLocalizations.of(context)!.incomingMailContinue, 
                      style: const TextStyle(color: AppTheme.accentGold, letterSpacing: 2)
                    ),
                  ),
                if (_isFinished)
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () async {
                        // Forzar un refresco del perfil para asegurar que el avatar esté cargado
                        try {
                          await Provider.of<PlayerProvider>(context, listen: false).refreshProfile();
                        } catch (e) {
                          debugPrint('Error refreshing profile in StoryScreen: $e');
                        }
                        
                        if (!context.mounted) return;
                        
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (_) => HomeScreen(eventId: widget.eventId),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryPurple,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      child: Text(AppLocalizations.of(context)!.startMission, 
                        style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2)
                      ),
                    ),
                  ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
