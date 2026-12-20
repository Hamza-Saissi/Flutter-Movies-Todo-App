import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:appmovie/main.dart';

void main() {
  testWidgets('Login screen is displayed', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Movie Planner'), findsOneWidget);
    expect(find.text('Imrane'), findsOneWidget);
    expect(find.text('Se connecter'), findsOneWidget);
  });

  testWidgets('Drawer slides out with navigation options',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Imrane');
    await tester.enterText(fields.at(1), 'imrane@example.com');
    await tester.enterText(fields.at(2), 'password123');
    await tester.tap(find.text('Se connecter'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();

    expect(find.text('Accueil'), findsOneWidget);
    expect(find.text('To-do List'), findsOneWidget);
    expect(find.text('Movies'), findsOneWidget);
    expect(find.text('Logout'), findsOneWidget);
    expect(find.text('imrane@example.com'), findsOneWidget);
  });
}
