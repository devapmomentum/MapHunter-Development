import 'package:flutter/material.dart';

enum ClueType {
  qrScan,
  geolocation,
  minigame,
  npcInteraction,
}

enum MinigameDifficulty { easy, medium, hard }

enum PuzzleType {
  slidingPuzzle,
  ticTacToe,
  hangman,
  tetris,
  findDifference,
  flags,
  minesweeper,
  snake,
  blockFill,
  memorySequence,
  drinkMixer,
  fastNumber,
  bagShuffle,
  emojiMovie,
  virusTap,
  droneDodge,
  holographicPanels,
  missingOperator,
  primeNetwork,
  percentageCalculation,
  chronologicalOrder,
  capitalCities,
  trueFalse;

  String get dbValue => toString().split('.').last;

  /// Difficulty level for automation and balancing
  MinigameDifficulty get difficulty {
    switch (this) {
      // EASY: Simple logic, fast completion
      case PuzzleType.slidingPuzzle:
      case PuzzleType.ticTacToe:
      case PuzzleType.trueFalse:
      case PuzzleType.virusTap:
      case PuzzleType.flags:
      case PuzzleType.fastNumber:
        return MinigameDifficulty.easy;

      // MEDIUM: Requires some focus or memory
      case PuzzleType.hangman:
      case PuzzleType.memorySequence:
      case PuzzleType.emojiMovie:
      case PuzzleType.bagShuffle:
      case PuzzleType.droneDodge:
      case PuzzleType.missingOperator:
      case PuzzleType.capitalCities:
        return MinigameDifficulty.medium;

      // HARD: High focus, strategy, or math
      case PuzzleType.tetris:
      case PuzzleType.minesweeper:
      case PuzzleType.snake:
      case PuzzleType.blockFill:
      case PuzzleType.holographicPanels:
      case PuzzleType.primeNetwork:
      case PuzzleType.percentageCalculation:
      case PuzzleType.chronologicalOrder:
      case PuzzleType.drinkMixer:
      case PuzzleType.findDifference:
        return MinigameDifficulty.hard;

      default:
        return MinigameDifficulty.medium;
    }
  }

  /// Whether this minigame is suitable for auto-generation
  bool get automationAvailable {
    return true;
  }

  /// Helper to get all puzzles of a specific difficulty
  static Iterable<PuzzleType> byDifficulty(MinigameDifficulty level) {
    return PuzzleType.values
        .where((p) => p.automationAvailable && p.difficulty == level);
  }

  String get label {
    switch (this) {
      case PuzzleType.ticTacToe:
        return '❌⭕ Tic Tac Toe';
      case PuzzleType.hangman:
        return '🔤 Hangman';
      case PuzzleType.slidingPuzzle:
        return '🧩 Sliding Puzzle';
      case PuzzleType.tetris:
        return '🧱 Tetris';
      case PuzzleType.findDifference:
        return '🔎 Find the Difference';
      case PuzzleType.flags:
        return '🏳️ Flags (Quiz)';
      case PuzzleType.minesweeper:
        return '💣 Minesweeper';
      case PuzzleType.snake:
        return '🐍 Snake';
      case PuzzleType.blockFill:
        return '🟦 Block Fill';
      case PuzzleType.emojiMovie:
        return '🎬 Guess the Movie';
      case PuzzleType.virusTap:
        return '🦠 Virus Tap (Whack-a-Mole)';
      case PuzzleType.droneDodge:
        return '🚁 Drone Dodge';
      case PuzzleType.holographicPanels:
        return '🔢 Holographic Panels';
      case PuzzleType.missingOperator:
        return '➕ Missing Operator';
      case PuzzleType.primeNetwork:
        return '🕸️ Prime Network';
      case PuzzleType.percentageCalculation:
        return '💯 Percentages';
      case PuzzleType.chronologicalOrder:
        return '📅 Chronological Order';
      case PuzzleType.capitalCities:
        return '🌍 Capital Cities';
      case PuzzleType.trueFalse:
        return '✅❌ True or False';
      case PuzzleType.memorySequence:
        return '🧠 Memory Sequence (Simon)';
      case PuzzleType.drinkMixer:
        return '🍹 Neon Cocktails (Mixer)';
      case PuzzleType.fastNumber:
        return '⚡ Fast Number';
      case PuzzleType.bagShuffle:
        return '🛍️ Bag Shuffle';
    }
  }

  bool get isAutoValidation {
    switch (this) {
      case PuzzleType.ticTacToe:
      case PuzzleType.slidingPuzzle:
      case PuzzleType.tetris:
      case PuzzleType.findDifference:
      case PuzzleType.flags:
      case PuzzleType.minesweeper:
      case PuzzleType.snake:
      case PuzzleType.blockFill:
      case PuzzleType.memorySequence: // Auto-validado al ganar
      case PuzzleType.drinkMixer:
      case PuzzleType.fastNumber:
      case PuzzleType.bagShuffle:
      case PuzzleType.emojiMovie:
      case PuzzleType.virusTap:
      case PuzzleType.droneDodge:
      case PuzzleType.holographicPanels:
      case PuzzleType.missingOperator:
      case PuzzleType.primeNetwork:
      case PuzzleType.percentageCalculation:
      case PuzzleType.chronologicalOrder:
      case PuzzleType.capitalCities:
      case PuzzleType.trueFalse:
        return true;
      default:
        return false;
    }
  }

  String get defaultQuestion {
    switch (this) {
      case PuzzleType.ticTacToe:
        return 'Win a game against the AI';
      case PuzzleType.slidingPuzzle:
        return 'Arrange the image correctly';
      case PuzzleType.hangman:
        return 'Hint about the word...';
      case PuzzleType.tetris:
        return 'Reach the target score';
      case PuzzleType.findDifference:
        return 'Find the different icon';
      case PuzzleType.flags:
        return 'Guess 5 flags correctly';
      case PuzzleType.minesweeper:
        return 'Uncover all safe cells';
      case PuzzleType.snake:
        return 'Eat 15 apples without crashing';
      case PuzzleType.blockFill:
        return 'Fill the entire path';
      case PuzzleType.memorySequence:
        return 'Repeat the color sequence correctly';
      case PuzzleType.drinkMixer:
        return 'Mix the colors to match the cocktail';
      case PuzzleType.fastNumber:
        return 'Write the 5-digit number that will briefly appear';
      case PuzzleType.bagShuffle:
        return 'Follow the bag containing the requested color';
      case PuzzleType.emojiMovie:
        return 'Guess the movie from the emojis';
      case PuzzleType.virusTap:
        return 'Eliminate 15 viruses before time runs out';
      case PuzzleType.droneDodge:
        return 'Survive 30 seconds dodging obstacles';
      case PuzzleType.holographicPanels:
        return 'Select the equation with the greatest result.';
      case PuzzleType.missingOperator:
        return 'Find the missing operator.';
      case PuzzleType.primeNetwork:
        return 'Tap only the prime numbers.';
      case PuzzleType.percentageCalculation:
        return 'Calculate the correct percentage.';
      case PuzzleType.chronologicalOrder:
        return 'Sort the events in chronological order.';
      case PuzzleType.capitalCities:
        return 'Select the correct capital.';
      case PuzzleType.trueFalse:
        return 'Answer 5 statements correctly.';
    }
  }
}

/// Base abstract class for all clues
abstract class Clue {
  final String id;
  final dynamic title; // String or Map<String, dynamic>
  final dynamic description; // String or Map<String, dynamic>
  final String hint;
  final ClueType type;
  final int xpReward;
  // final int coinReward; // REMOVED
  bool isCompleted;
  bool isLocked;
  final int sequenceIndex;

  // Universal coordinates for all clue types (including Minigames)
  final double? latitude;
  final double? longitude;
  final String? qrCode;

  // Puzzle and Riddle data (Universal for all clues)
  final String? minigameUrl;
  final String? riddleQuestion;
  final String? riddleAnswer;
  final PuzzleType puzzleType;

  /// Effective puzzle type (used to be assignedPuzzleType ?? puzzleType)
  /// Now that Station Mode is removed, it simply returns puzzleType.
  PuzzleType get effectivePuzzleType => puzzleType;

  Clue({
    required this.id,
    required this.title,
    this.description = '', // DEPRECATED: Campo opcional, ya no se requiere
    required this.hint,
    required this.type,
    this.xpReward = 50,
    // this.coinReward = 10,
    this.isCompleted = false,
    this.isLocked = true,
    this.sequenceIndex = 0,
    this.latitude,
    this.longitude,
    this.qrCode,
    this.minigameUrl,
    this.riddleQuestion,
    this.riddleAnswer,
    this.puzzleType = PuzzleType.slidingPuzzle,
  });

  // --- MOCK FACTORY FOR PRACTICE ---
  factory Clue.mock(PuzzleType type) {
    return PhysicalClue(
      id: 'practice_${type.name}',
      title: {
        'es': 'ZONA DE ENTRENAMIENTO',
        'en': 'PRACTICE ZONE',
      },
      hint: 'Practica este minijuego para dominar el evento.',
      type: ClueType.minigame,
      xpReward: 0,
      isCompleted: false,
      isLocked: false,
      puzzleType: type,
    );
  }

  String getLocalizedTitle(String locale) {
    if (title is Map) {
      return title[locale] ?? title['es'] ?? title['en'] ?? '';
    }
    String str = title.toString();
    if (locale == 'en') {
      if (str.startsWith('Minijuego')) {
        return str.replaceFirst('Minijuego', 'Mission');
      }
      if (str.contains('Competencia Online')) {
        return str.replaceFirst('Competencia Online', 'Online Competition');
      }
      if (str == 'Nivel') return 'Level';
      if (str == 'Progreso') return 'Progress';
      // Profesiones / Ranks
      if (str == 'Novato' || str == 'Novice') return 'Novice';
      if (str == 'Guerrero' || str == 'Warrior') return 'Warrior';
      if (str == 'Velocista' || str == 'Speedrunner') return 'Speedrunner';
      if (str == 'Estratega' || str == 'Strategist') return 'Strategist';
      if (str == 'Equilibrado' || str == 'Balanced') return 'Balanced';
    }
    return str;
  }

  String getLocalizedDescription(String locale) {
    if (description is Map) {
      return description[locale] ?? description['es'] ?? description['en'] ?? '';
    }
    return description.toString();
  }

  /// Abstract getters
  String get typeName;
  String get typeIcon;

  /// Strategy Pattern: Each clue type knows how to check its own unlock requirements.
  Future<bool> checkUnlockRequirements();

  factory Clue.fromJson(Map<String, dynamic> json) {
    // Safety check for image URLs in JSON
    String? image = json['image_url'];
    if (image != null &&
        (image.contains('C:/') || image.contains('file:///'))) {
      // local path handling
    }

    final typeStr = json['type'] as String?;
    final type = ClueType.values.firstWhere(
      (e) => e.toString().split('.').last == typeStr,
      orElse: () => ClueType.qrScan,
    );

    if (type == ClueType.minigame) {
      return OnlineClue.fromJson(json, type);
    } else {
      return PhysicalClue.fromJson(json, type);
    }
  }
}

class PhysicalClue extends Clue {
  PhysicalClue({
    required super.id,
    required super.title,
    super.description,
    required super.hint,
    required super.type,
    super.xpReward,
    // super.coinReward, // REMOVED
    super.isCompleted,
    super.isLocked,
    super.sequenceIndex,
    super.latitude,
    super.longitude,
    super.qrCode,
    super.minigameUrl,
    super.riddleQuestion,
    super.riddleAnswer,
    super.puzzleType = PuzzleType.slidingPuzzle,
  });

  factory PhysicalClue.fromJson(Map<String, dynamic> json, ClueType type) {
    return PhysicalClue(
      id: json['id'].toString(),
      title: json['title'],
      description: json['description'] ?? '',
      hint: json['hint'] ?? '',
      type: type,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      qrCode: json['qr_code'],
      xpReward: (json['xp_reward'] as num?)?.toInt() ?? 50,
      isCompleted: json['isCompleted'] ?? json['is_completed'] ?? false,
      isLocked: json['isLocked'] ?? json['is_locked'] ?? true,
      sequenceIndex: json['sequence_index'] ?? 0,
      minigameUrl: json['minigame_url'],
      riddleQuestion: json['riddle_question'],
      riddleAnswer: json['riddle_answer'],
      puzzleType: json['puzzle_type'] != null
          ? PuzzleType.values.firstWhere(
              (e) => e.toString().split('.').last == json['puzzle_type'],
              orElse: () => PuzzleType.slidingPuzzle,
            )
          : PuzzleType.slidingPuzzle,
    );
  }

  @override
  String get typeName {
    switch (type) {
      case ClueType.qrScan:
        return 'Scan QR';
      case ClueType.geolocation:
        return 'Location';
      case ClueType.npcInteraction:
        return 'Merchant';
      default:
        return 'Physical';
    }
  }

  @override
  String get typeIcon {
    switch (type) {
      case ClueType.qrScan:
        return '📷';
      case ClueType.geolocation:
        return '📍';
      case ClueType.npcInteraction:
        return '🏪';
      default:
        return '📍';
    }
  }

  @override
  Future<bool> checkUnlockRequirements() async {
    return false;
  }
}

class OnlineClue extends Clue {
  OnlineClue({
    required super.id,
    required super.title,
    super.description,
    required super.hint,
    required super.type,
    super.xpReward,
    super.isCompleted,
    super.isLocked,
    super.sequenceIndex,
    super.minigameUrl,
    super.riddleQuestion,
    super.riddleAnswer,
    super.puzzleType = PuzzleType.slidingPuzzle,
    super.latitude,
    super.longitude,
    super.qrCode,
  });

  factory OnlineClue.fromJson(Map<String, dynamic> json, ClueType type) {
    return OnlineClue(
      id: json['id'].toString(),
      title: json['title'],
      description: json['description'] ?? '',
      hint: json['hint'] ?? '',
      type: type,
      minigameUrl: json['minigame_url'],
      riddleQuestion: json['riddle_question'],
      riddleAnswer: json['riddle_answer'],
      puzzleType: json['puzzle_type'] != null
          ? PuzzleType.values.firstWhere(
              (e) => e.toString().split('.').last == json['puzzle_type'],
              orElse: () => PuzzleType.slidingPuzzle,
            )
          : PuzzleType.slidingPuzzle,
      xpReward: (json['xp_reward'] as num?)?.toInt() ?? 50,
      isCompleted: json['isCompleted'] ?? json['is_completed'] ?? false,
      isLocked: json['isLocked'] ?? json['is_locked'] ?? true,
      sequenceIndex: json['sequence_index'] ?? 0,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      qrCode: json['qr_code'],
    );
  }

  @override
  String get typeName => 'Mission';

  @override
  String get typeIcon => '🎮';

  @override
  Future<bool> checkUnlockRequirements() async {
    return true;
  }
}
