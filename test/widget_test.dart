import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:belajar_flutter_thahar/main.dart';

void main() {
  testWidgets('Praktikum page toggles image and shows snackbar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PraktikumApp());

    expect(find.text('Praktikum Tugas 2'), findsOneWidget);
    expect(find.text('Warna Background'), findsOneWidget);
    expect(find.text('Tampilkan Gambar'), findsOneWidget);
    expect(find.text('Tombol Lain'), findsOneWidget);

    await tester.tap(find.text('Tampilkan Gambar'));
    await tester.pump();

    expect(find.text('Warna Background'), findsNothing);
    expect(find.byType(Image), findsOneWidget);
    expect(find.text('Kembali ke Warna'), findsOneWidget);

    await tester.tap(find.text('Tombol Lain'));
    await tester.pump();

    expect(find.text('Tombol lain ditekan!'), findsOneWidget);
  });
}
