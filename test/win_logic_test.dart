import 'package:flutter_test/flutter_test.dart';
import 'package:map_hunter/features/game/widgets/minigames/tic_tac_toe_minigame.dart';

void main() {
  group('TicTacToe Win Logic Tests', () {
    test('Row win detection', () {
      final board = ['X', 'X', 'X', '', '', '', '', '', ''];
      expect(isTicTacToeWinFor(board, 'X'), isTrue);
    });

    test('Column win detection', () {
      final board = ['O', '', '', 'O', '', '', 'O', '', ''];
      expect(isTicTacToeWinFor(board, 'O'), isTrue);
    });

    test('Diagonal win detection (TL-BR)', () {
      final board = ['X', '', '', '', 'X', '', '', '', 'X'];
      expect(isTicTacToeWinFor(board, 'X'), isTrue);
    });

    test('Diagonal win detection (TR-BL)', () {
      final board = ['', '', 'O', '', 'O', '', 'O', '', ''];
      expect(isTicTacToeWinFor(board, 'O'), isTrue);
    });

    test('No win detection', () {
      final board = ['X', 'O', 'X', 'X', 'O', 'O', 'O', 'X', 'X'];
      expect(isTicTacToeWinFor(board, 'X'), isFalse);
      expect(isTicTacToeWinFor(board, 'O'), isFalse);
    });
    
    test('Screenshot 2 Case (Diagonal 0, 4, 8)', () {
      // Row 1: X (0), ? (1), O (2)
      // Row 2: O (3), X (4), ? (5)
      // Row 3: X (6), ? (7), X (8)
      final board = ['X', '', 'O', 'O', 'X', '', 'X', '', 'X'];
      expect(isTicTacToeWinFor(board, 'X'), isTrue);
    });
  });
}
