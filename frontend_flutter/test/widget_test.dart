import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend_flutter/main.dart';

void main() {
  testWidgets('Shows Tic Tac Toe title and initial status', (WidgetTester tester) async {
    await tester.pumpWidget(const TicTacToeApp());

    expect(find.text('Tic Tac Toe'), findsOneWidget);
    expect(find.textContaining('Your move, X'), findsOneWidget);
  });

  testWidgets('Tap places an X, then O', (WidgetTester tester) async {
    await tester.pumpWidget(const TicTacToeApp());
    // First tap: index 0 -> X
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();
    expect(find.text('X'), findsWidgets);

    // Second tap: choose another tile -> O
    final allTiles = find.byType(InkWell);
    await tester.tap(allTiles.at(1));
    await tester.pumpAndSettle();
    expect(find.text('O'), findsWidgets);
  });
}
