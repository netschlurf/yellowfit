import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yellowfit/main.dart';
import 'package:yellowfit/theme/app_theme.dart';

void main() {
  testWidgets('shows app title and switches between tabs', (tester) async {
    await tester.pumpWidget(const PamukFitnessApp());

    expect(find.widgetWithText(AppBar, 'Pamuk Fitness'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byIcon(Icons.fitness_center), findsWidgets);

    await tester.tap(find.widgetWithText(NavigationDestination, 'Statistik'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.bar_chart), findsWidgets);

    await tester.tap(find.widgetWithText(NavigationDestination, 'Profil'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.person), findsWidgets);
  });

  testWidgets('uses dark yellow-black theme', (tester) async {
    await tester.pumpWidget(const PamukFitnessApp());

    final context = tester.element(find.byType(Scaffold));
    final theme = Theme.of(context);
    expect(theme.brightness, Brightness.dark);
    expect(theme.colorScheme.primary, AppColors.yellow);
    expect(theme.scaffoldBackgroundColor, AppColors.black);
  });
}
