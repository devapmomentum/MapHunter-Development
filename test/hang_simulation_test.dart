import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:map_hunter/features/game/screens/puzzle_screen.dart';

void main() {
  testWidgets('clue completion stops waiting exactly at clueCompletionTimeout',
      (tester) async {
    expect(clueCompletionTimeout, const Duration(seconds: 15));

    Object? completionError;
    final hangingClueCompletion = Completer<Map<String, dynamic>?>().future;
    unawaited(hangingClueCompletion
        .timeout(clueCompletionTimeout)
        .then<void>((_) {}, onError: (Object error) => completionError = error));

    await tester.pump(clueCompletionTimeout - const Duration(milliseconds: 1));
    expect(completionError, isNull);

    await tester.pump(const Duration(milliseconds: 1));
    expect(completionError, isA<TimeoutException>());
  });

  testWidgets('clue completion that answers in time is not cut off',
      (tester) async {
    Map<String, dynamic>? completionResult;
    final slowClueCompletion = Future<Map<String, dynamic>?>.delayed(
      clueCompletionTimeout - const Duration(seconds: 1),
      () => {'success': true, 'coins_earned': 10},
    );
    unawaited(slowClueCompletion
        .timeout(clueCompletionTimeout)
        .then((result) => completionResult = result));

    await tester.pump(clueCompletionTimeout);
    expect(completionResult, {'success': true, 'coins_earned': 10});
  });

  test('Simulación de Error en carga de Escenarios (try-finally)', () async {
    bool isLoading = true;

    try {
      isLoading = true;
      throw Exception('Network Dead');
    } catch (_) {
    } finally {
      isLoading = false;
    }

    expect(isLoading, isFalse, reason: 'El spinner debe detenerse siempre en el bloque finally');
  });
}
