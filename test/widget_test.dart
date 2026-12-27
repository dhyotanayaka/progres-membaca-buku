import 'package:dhyota_nayaka_2401010032/main.dart';
import 'package:dhyota_nayaka_2401010032/models/book.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const book = Book(
    id: '1',
    title: 'Laskar Pelangi',
    author: 'Andrea Hirata',
    totalPages: 200,
    lastPage: 0,
    status: ReadingStatus.belumMulai,
  );

  test('status otomatis Selesai saat halaman terakhir sama dengan jumlah', () {
    expect(book.withLastPage(200).status, ReadingStatus.selesai);
    expect(book.withLastPage(200).percent, 100);
    expect(book.withLastPage(199).status, ReadingStatus.sedangDibaca);
    expect(book.withLastPage(199).percent, 99);
  });

  test('toJson dan fromJson menjaga data', () {
    final copy = Book.fromJson(book.withLastPage(50).toJson());
    expect(copy.title, 'Laskar Pelangi');
    expect(copy.lastPage, 50);
    expect(copy.status, ReadingStatus.sedangDibaca);
  });

  testWidgets('menampilkan pesan saat daftar kosong', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const ReadingProgressApp());
    await tester.pumpAndSettle();
    expect(find.text('Belum ada data buku'), findsOneWidget);
  });
}
