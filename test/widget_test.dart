import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_list_grid_view/main.dart';

void main() {
  testWidgets('Menampilkan daftar film dan bisa toggle list/grid', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FilmKuApp());
    await tester.pumpAndSettle();

    expect(find.text('FilmKu'), findsOneWidget);
    expect(find.text('Interstellar'), findsOneWidget);
    expect(find.byIcon(Icons.grid_view), findsOneWidget);

    await tester.tap(find.byIcon(Icons.grid_view));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.view_list), findsOneWidget);
    expect(find.text('Inception'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.view_list));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.grid_view), findsOneWidget);
  });
}
