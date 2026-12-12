import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cinema_sachuk/main.dart';
import 'package:cinema_sachuk/state/app_state.dart';

GoRouter routerOf(WidgetTester tester) {
  return GoRouter.of(tester.element(find.byType(Scaffold).first));
}

void main() {
  setUp(() {
    auth.logout();
  });

  testWidgets('starts on movies tab', (tester) async {
    await tester.pumpWidget(const CinemaApp());
    await tester.pumpAndSettle();

    expect(find.text('Афіша'), findsWidgets);
  });

  testWidgets('unknown address shows error screen', (tester) async {
    await tester.pumpWidget(const CinemaApp());
    await tester.pumpAndSettle();

    routerOf(tester).go('/abc');
    await tester.pumpAndSettle();

    expect(find.text('Сторінку не знайдено'), findsOneWidget);
  });

  testWidgets('guest goes to login and comes back', (tester) async {
    await tester.pumpWidget(const CinemaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Мої квитки'));
    await tester.pumpAndSettle();
    expect(find.text('Увійти як глядач'), findsOneWidget);

    await tester.tap(find.text('Увійти як глядач'));
    await tester.pumpAndSettle();
    expect(find.text('Квитків поки немає'), findsOneWidget);
  });

  testWidgets('user cannot open admin', (tester) async {
    auth.login('Олег');
    await tester.pumpWidget(const CinemaApp());
    await tester.pumpAndSettle();

    routerOf(tester).go('/admin');
    await tester.pumpAndSettle();
    expect(find.text('Адмін-панель'), findsNothing);

    auth.login('Адмін', isAdmin: true);
    routerOf(tester).go('/admin');
    await tester.pumpAndSettle();
    expect(find.text('Адмін-панель'), findsOneWidget);
  });

  testWidgets('movie opens by path parameter', (tester) async {
    await tester.pumpWidget(const CinemaApp());
    await tester.pumpAndSettle();

    routerOf(tester).go('/movies/m3');
    await tester.pumpAndSettle();
    expect(find.text('Зоряний десант'), findsWidgets);
  });

  testWidgets('tabs keep their state after login', (tester) async {
    await tester.pumpWidget(const CinemaApp());
    await tester.pumpAndSettle();

    routerOf(tester).go('/movies/m3');
    await tester.pumpAndSettle();

    await tester.tap(find.text('Мої квитки'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Увійти як глядач'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Афіша'));
    await tester.pumpAndSettle();
    expect(find.text('Зоряний десант'), findsWidgets);
  });
}
