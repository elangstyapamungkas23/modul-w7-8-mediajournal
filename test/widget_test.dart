// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:modul_pratikum_w7_8/main.dart';

void main() {
  testWidgets('App loads and navigates between modes', (
    WidgetTester tester,
  ) async {
    // Jalankan aplikasi utama
    await tester.pumpWidget(const MediaJournalApp());
    await tester.pumpAndSettle();

    // 🔹 Cek tampilan awal (mode Catatan)
    expect(find.text('Catatan & File I/O'), findsOneWidget);
    expect(find.text('Tulis catatan'), findsOneWidget);

    // 🔹 Coba ketik sesuatu dan simpan
    await tester.enterText(find.byType(TextField), 'Halo Dunia Flutter!');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Simpan'));
    await tester.pump();

    // Tidak ada error berarti fungsi save bekerja
    expect(find.text('Halo Dunia Flutter!'), findsOneWidget);

    // 🔹 Buka menu dan pilih mode Kamera
    await tester.tap(find.byType(PopupMenuButton<PageMode>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kamera'));
    await tester.pumpAndSettle();

    // Cek apakah berpindah ke mode Kamera
    expect(find.textContaining('Kamera'), findsOneWidget);
    expect(find.textContaining('Belum ada gambar'), findsOneWidget);

    // 🔹 Buka menu dan pilih mode Video
    await tester.tap(find.byType(PopupMenuButton<PageMode>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Video'));
    await tester.pumpAndSettle();

    // Cek apakah berpindah ke mode Video
    expect(find.textContaining('Media Player'), findsOneWidget);
    expect(
      find.widgetWithIcon(ElevatedButton, Icons.play_arrow),
      findsOneWidget,
    );
  });
}
