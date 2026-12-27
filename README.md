# Progres Membaca Buku

Nama: Dhyota Nayaka
NIM: 2401010032
Mata kuliah: Pemrograman Mobile (SI23P0704), kelas SI PAGI1

## Cara menjalankan
Butuh Flutter 3.35 atau lebih baru.

    flutter create --platforms=android --project-name dhyota_nayaka_2401010032 .
    flutter pub get
    flutter analyze
    flutter test
    flutter run

Perintah `flutter create` hanya perlu sekali, untuk membuat folder `android/`.

## Struktur
- `lib/models/book.dart` : model, toJson/fromJson, aturan status
- `lib/services/book_storage.dart` : penyimpanan shared_preferences
- `lib/pages/` : daftar, form (tambah dan ubah), detail
- `lib/widgets/book_progress.dart` : bar dan persentase progres
