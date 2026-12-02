import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:map_hunter/features/game/widgets/minigames/game_over_overlay.dart';
import 'package:map_hunter/l10n/app_localizations.dart';

Widget localizedOverlayApp(Locale locale, GameOverOverlay overlay) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: Stack(children: [overlay])),
  );
}

void main() {
  testWidgets('game over overlay shows the result and localized actions',
      (WidgetTester tester) async {
    var retryTaps = 0;
    var exitTaps = 0;

    await tester.pumpWidget(localizedOverlayApp(
      const Locale('es'),
      GameOverOverlay(
        title: 'SIN VIDAS',
        message: 'Te quedaste sin vidas',
        onRetry: () => retryTaps++,
        onExit: () => exitTaps++,
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('SIN VIDAS'), findsOneWidget);
    expect(find.text('Te quedaste sin vidas'), findsOneWidget);
    expect(find.text('REINTENTAR'), findsOneWidget);
    expect(find.text('SALIR'), findsOneWidget);

    await tester.tap(find.text('REINTENTAR'));
    await tester.tap(find.text('SALIR'));
    expect(retryTaps, 1);
    expect(exitTaps, 1);
  });

  testWidgets('game over overlay hides the retry action when it cannot retry',
      (WidgetTester tester) async {
    await tester.pumpWidget(localizedOverlayApp(
      const Locale('en'),
      GameOverOverlay(
        title: 'GAME OVER',
        message: 'No lives left',
        onExit: () {},
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('RETRY'), findsNothing);
    expect(find.text('EXIT'), findsOneWidget);
  });
}
