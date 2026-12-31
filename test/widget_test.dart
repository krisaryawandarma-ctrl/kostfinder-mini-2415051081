import 'package:flutter_test/flutter_test.dart';
import 'package:kosfinder_mini/main.dart';

void main() {
  testWidgets('Menampilkan daftar kos dan filter pencarian', (tester) async {
    await tester.pumpWidget(const KosFinderMini());

    expect(find.text('KosFinder Mini'), findsOneWidget);
    expect(find.text('Kos Melati'), findsOneWidget);
  });
}
