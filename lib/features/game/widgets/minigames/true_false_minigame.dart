import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../models/clue.dart';
import '../../providers/game_provider.dart';
import '../../providers/connectivity_provider.dart';
import '../../../../core/theme/app_theme.dart';
import 'game_over_overlay.dart';
import '../../utils/minigame_logic_helper.dart';
import '../../../auth/providers/player_provider.dart';
import '../../../mall/screens/mall_screen.dart';

class TrueFalseMinigame extends StatefulWidget {
  final Clue clue;
  final VoidCallback onSuccess;

  const TrueFalseMinigame({
    super.key,
    required this.clue,
    required this.onSuccess,
  });

  @override
  State<TrueFalseMinigame> createState() => _TrueFalseMinigameState();
}

class TFStatement {
  final String text;
  final bool isTrue;
  final String
      correction; // Shown if false and user gets it wrong (educational)

  TFStatement(this.text, this.isTrue, {this.correction = ""});
}

class _TrueFalseMinigameState extends State<TrueFalseMinigame> {
  // Config
  static const int _targetScore =
      5; // Streak or total? Let's say total for now.
  static const int _gameDurationSeconds = 45; // Faster pace

  // Data
  List<TFStatement> _allStatements =
      []; // Empty initially, loaded from Supabase

  // State
  int _score = 0;
  int _secondsRemaining = _gameDurationSeconds;
  bool _isGameOver = false;
  bool _isProcessingSelection = false; // Guard against double-taps

  List<TFStatement> _shuffledStatements = [];
  int _currentStatementIndex = 0;
  late TFStatement _currentStatement;

  // Overlay
  bool _showOverlay = false;
  String _overlayTitle = "";
  String _overlayMessage = "";
  bool _canRetry = false;
  bool _showShopButton = false;

  Timer? _gameTimer;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _loadDataAndStart();
  }

  Future<void> _loadDataAndStart() async {
    final gameProvider = Provider.of<GameProvider>(context, listen: false);

    // Listado local robusto de preguntas para asegurar variedad inmediata
    final List<TFStatement> localStatements = [
      TFStatement(AppLocalizations.of(context)!.tf_q1, true),
      TFStatement(AppLocalizations.of(context)!.tf_q2, false, correction: AppLocalizations.of(context)!.tf_q2_c),
      TFStatement(AppLocalizations.of(context)!.tf_q3, false, correction: AppLocalizations.of(context)!.tf_q3_c),
      TFStatement(AppLocalizations.of(context)!.tf_q4, true),
      TFStatement(AppLocalizations.of(context)!.tf_q5, true),
      TFStatement(AppLocalizations.of(context)!.tf_q6, false, correction: AppLocalizations.of(context)!.tf_q6_c),
      TFStatement(AppLocalizations.of(context)!.tf_q7, false, correction: AppLocalizations.of(context)!.tf_q7_c),
      TFStatement(AppLocalizations.of(context)!.tf_q8, true),
      TFStatement(AppLocalizations.of(context)!.tf_q9, true),
      TFStatement(AppLocalizations.of(context)!.tf_q10, false, correction: AppLocalizations.of(context)!.tf_q10_c),
      TFStatement(AppLocalizations.of(context)!.tf_q11, true),
      TFStatement(AppLocalizations.of(context)!.tf_q12, true),
      TFStatement(AppLocalizations.of(context)!.tf_q13, false, correction: AppLocalizations.of(context)!.tf_q13_c),
      TFStatement(AppLocalizations.of(context)!.tf_q14, false, correction: AppLocalizations.of(context)!.tf_q14_c),
      TFStatement(AppLocalizations.of(context)!.tf_q15, true),
    ];

    // Intentar cargar datos de la base de datos
    final locale = Localizations.localeOf(context).languageCode;
    await gameProvider.loadMinigameData(locale: locale);

    if (mounted) {
      setState(() {
        // Combinar local + DB y eliminar duplicados
        // Normalizamos el texto (trim y minúsculas) para usarlo como clave.
        // Si hay colisión, la versión de la DB (dbMap) sobrescribe a la local.
        final Map<String, TFStatement> integratedMap = {};

        for (var s in localStatements) {
          integratedMap[s.text.trim().toLowerCase()] = s;
        }

        for (var e in gameProvider.minigameTFStatements) {
          final text = e['statement'].toString();
          final isTrue = e['isTrue'] as bool;
          final correction = e['correction']?.toString() ?? "";
          integratedMap[text.trim().toLowerCase()] =
              TFStatement(text, isTrue, correction: correction);
        }

        _allStatements = integratedMap.values.toList();

        if (_allStatements.isNotEmpty) {
          _startGame();
        } else {
          _allStatements = localStatements;
          _startGame();
        }
      });
    }
  }

  void _startGame() {
    _score = 0;
    _secondsRemaining = _gameDurationSeconds;
    _isGameOver = false;
    _showOverlay = false;

    // Prepare shuffled pool to avoid repeats
    _shuffledStatements = List<TFStatement>.from(_allStatements)
      ..shuffle(_random);
    _currentStatementIndex = 0;

    _generateRound();
    _startTimer();
  }

  void _startTimer() {
    _gameTimer?.cancel();
    _gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || _isGameOver) {
        timer.cancel();
        return;
      }
      setState(() {
        // [FIX] Pause timer if connectivity is bad OR if game is frozen (sabotage)
        final gameProvider = Provider.of<GameProvider>(context, listen: false);
        final connectivityByProvider =
            Provider.of<ConnectivityProvider>(context, listen: false);
        if (!connectivityByProvider.isOnline || gameProvider.isPaused) {
          return; // Skip tick
        }

        if (_secondsRemaining > 0) {
          _secondsRemaining--;
        } else {
          _endGame(win: false, reason: AppLocalizations.of(context)!.timeOut);
        }
      });
    });
  }

  void _generateRound() {
    if (_shuffledStatements.isEmpty) return;

    if (_currentStatementIndex >= _shuffledStatements.length) {
      _shuffledStatements.shuffle(_random);
      _currentStatementIndex = 0;
    }

    _currentStatement = _shuffledStatements[_currentStatementIndex];
    _currentStatementIndex++;
  }

  Future<void> _handleSelection(bool selectedTrue) async {
    if (_isGameOver || _isProcessingSelection) return;

    // [FIX] Prevent interaction if offline
    final connectivity =
        Provider.of<ConnectivityProvider>(context, listen: false);
    if (!connectivity.isOnline) return;

    setState(() => _isProcessingSelection = true);

    if (selectedTrue == _currentStatement.isTrue) {
      setState(() {
        _score++;
      });

      if (_score >= _targetScore) {
        _endGame(win: true);
      } else {
        // Small delay for feedback and to prevent immediate next-round taps
        await Future.delayed(const Duration(milliseconds: 300));
        if (mounted) {
          setState(() {
            _generateRound();
            _isProcessingSelection = false;
          });
        }
      }
    } else {
      await _handleMistake();
      if (mounted) {
        setState(() => _isProcessingSelection = false);
      }
    }
  }

  Future<void> _handleMistake() async {
    _gameTimer?.cancel();
    final playerProvider = Provider.of<PlayerProvider>(context, listen: false);
    if (playerProvider.currentPlayer != null) {
      final newLives = await MinigameLogicHelper.executeLoseLife(context);
      if (!mounted) return;

      final correctionText = _currentStatement.isTrue
          ? AppLocalizations.of(context)!.statementTrue
          : (_currentStatement.correction.isNotEmpty
              ? _currentStatement.correction
              : AppLocalizations.of(context)!.statementFalse);

      if (newLives <= 0) {
        _endGame(
            win: false,
            reason: "${AppLocalizations.of(context)!.incorrectAnswer}.\n\n$correctionText",
            lives: newLives);
      } else {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            backgroundColor: AppTheme.surfaceDark,
            title: Text(AppLocalizations.of(context)!.incorrectAnswer,
                style: TextStyle(color: AppTheme.dangerRed, fontSize: 18)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(AppLocalizations.of(context)!.aboutLabel, style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 8),
                Text(_currentStatement.text,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
                const SizedBox(height: 15),
                Text(AppLocalizations.of(context)!.realityLabel,
                    style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 8),
                Text(correctionText,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: AppTheme.accentGold,
                        fontWeight: FontWeight.bold,
                        fontSize: 18)),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _generateRound();
                  _startTimer();
                },
                child: Text(AppLocalizations.of(context)!.trueLabel,
                    style: const TextStyle(color: AppTheme.accentGold)),
              ),
            ],
          ),
        );
      }
    }
  }

  void _endGame({required bool win, String? reason, int? lives}) {
    _gameTimer?.cancel();
    setState(() {
      _isGameOver = true;
    });

    if (win) {
      widget.onSuccess();
    } else {
      final currentLives = lives ??
          Provider.of<PlayerProvider>(context, listen: false)
              .currentPlayer
              ?.lives ??
          0;

      setState(() {
        _showOverlay = true;
        _overlayTitle = currentLives <= 0 ? "GAME OVER" : AppLocalizations.of(context)!.tryAgainTitle;
        _overlayMessage = reason ?? AppLocalizations.of(context)!.incorrectAnswerMsg;
        _canRetry = currentLives > 0;
        _showShopButton = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: _allStatements.isEmpty ||
                  (_allStatements.length == 1 &&
                      _allStatements.first.text.contains("Error"))
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircularProgressIndicator(color: AppTheme.accentGold),
                      const SizedBox(height: 10),
                      Text(AppLocalizations.of(context)!.loadingChallenge,
                          style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Título con Glow Cibernético
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: AppTheme.accentGold.withValues(alpha: 0.5)),
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.accentGold.withValues(alpha: 0.1),
                            blurRadius: 10,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: Text(
                        AppLocalizations.of(context)!.trueFalseChallenge,
                        style: const TextStyle(
                          color: AppTheme.accentGold,
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2.0,
                          shadows: [
                            Shadow(color: AppTheme.accentGold, blurRadius: 12),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                        height:
                            MediaQuery.of(context).size.height < 700 ? 5 : 15),

                    // Stats Bar (Glassmorphic)
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatItem(
                            icon: Icons.timer_outlined,
                            label: AppLocalizations.of(context)!.timerLabel,
                            value: "$_secondsRemaining",
                            color: _secondsRemaining < 10
                                ? AppTheme.dangerRed
                                : Colors.white,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: _buildStatItem(
                            icon: Icons.bolt_rounded,
                            label: AppLocalizations.of(context)!.goalLabel,
                            value: "$_score / $_targetScore",
                            color: AppTheme.successGreen,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                        height:
                            MediaQuery.of(context).size.height < 700 ? 5 : 15),

                    // Statement Card (Panel principal)
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(
                          MediaQuery.of(context).size.height < 700 ? 16 : 28),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(28),
                        border:
                            Border.all(color: Colors.white.withValues(alpha: 0.15)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.4),
                            blurRadius: 30,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            constraints: BoxConstraints(
                              minHeight:
                                  MediaQuery.of(context).size.height < 700
                                      ? 80
                                      : 180,
                            ),
                            padding: EdgeInsets.all(
                                MediaQuery.of(context).size.height < 700
                                    ? 12
                                    : 24),
                            decoration: BoxDecoration(
                              color: AppTheme.accentGold.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.psychology_outlined,
                                color: AppTheme.accentGold,
                                size: MediaQuery.of(context).size.height < 700
                                    ? 24
                                    : 32),
                          ),
                          const SizedBox(height: 15),
                          AutoSizeText(
                            _currentStatement.text,
                            textAlign: TextAlign.center,
                            maxLines: 4,
                            minFontSize: 14,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                height: 1.3),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                        height:
                            MediaQuery.of(context).size.height < 700 ? 10 : 30),

                    // Buttons de Acción
                    Row(
                      children: [
                        Expanded(
                          child: _buildActionButton(
                            label: AppLocalizations.of(context)!.falseLabel,
                            color: AppTheme.dangerRed,
                            icon: Icons.close_rounded,
                            onPressed: () => _handleSelection(false),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: _buildActionButton(
                            label: AppLocalizations.of(context)!.trueLabel,
                            color: AppTheme.successGreen,
                            icon: Icons.check_rounded,
                            onPressed: () => _handleSelection(true),
                            darkText: true,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
        ),

        // Overlay de Game Over
        if (_showOverlay)
          GameOverOverlay(
            title: _overlayTitle,
            message: _overlayMessage,
            onRetry: _canRetry ? _resetGame : null,
            onGoToShop: _showShopButton
                ? () async {
                    await Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const MallScreen()));
                    if (context.mounted) {
                      final player =
                          Provider.of<PlayerProvider>(context, listen: false)
                              .currentPlayer;
                      if ((player?.lives ?? 0) > 0) _resetGame();
                    }
                  }
                : null,
            onExit: () => Navigator.pop(context),
          ),
      ],
    );
  }

  void _resetGame() {
    setState(() {
      _isGameOver = false;
      _showOverlay = false;
    });
    _startGame();
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    super.dispose();
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color.withValues(alpha: 0.6), size: 14),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.4),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required Color color,
    required IconData icon,
    required VoidCallback onPressed,
    bool darkText = false,
  }) {
    return Container(
      height: 68,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.25),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: darkText ? Colors.black : Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 24),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
