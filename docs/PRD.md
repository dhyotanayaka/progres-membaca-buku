# PRD: Progres Membaca Buku (Dhyota Nayaka, 2401010032)

## Data
Judul buku, penulis, jumlah halaman, halaman terakhir dibaca, status
(Belum Mulai, Sedang Dibaca, Selesai).

## Halaman
1. Daftar buku (ListView.builder, persentase di tiap item, pesan jika kosong)
2. Form buku (tambah dan ubah, validasi)
3. Detail buku (ubah, hapus dengan konfirmasi, perbarui halaman terakhir)

## Syarat
- Flutter dan Dart, berjalan di emulator atau HP Android
- Navigator.push / Navigator.pop, data dikirim antar halaman
- CRUD, Form + TextFormField + validator
- shared_preferences berisi JSON
- Nama aplikasi di AppBar halaman utama
- flutter analyze tanpa error

## Aturan
- Halaman terakhir tidak boleh lebih besar dari jumlah halaman
- Jika sama dengan jumlah halaman, status otomatis Selesai
- Halaman terakhir di atas 0 dan belum penuh: Sedang Dibaca
- Memilih Selesai di form mengisi halaman terakhir dengan jumlah halaman;
  memilih Belum Mulai mengisinya dengan 0

## Daftar uji manual
- [ ] Daftar kosong menampilkan "Belum ada data buku"
- [ ] Tambah, lihat, ubah, hapus buku
- [ ] Field kosong ditolak; halaman terakhir > jumlah halaman ditolak
- [ ] Perbarui halaman dari detail sampai penuh: status menjadi Selesai
- [ ] Tutup aplikasi sepenuhnya, buka lagi: data masih ada
