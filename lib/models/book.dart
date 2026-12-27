enum ReadingStatus {
  belumMulai('Belum Mulai'),
  sedangDibaca('Sedang Dibaca'),
  selesai('Selesai');

  const ReadingStatus(this.label);

  final String label;
}

/// Menentukan status yang konsisten dengan halaman terakhir dibaca.
ReadingStatus resolveStatus(int lastPage, int totalPages, ReadingStatus chosen) {
  if (totalPages > 0 && lastPage >= totalPages) return ReadingStatus.selesai;
  if (lastPage > 0) return ReadingStatus.sedangDibaca;
  return chosen == ReadingStatus.selesai ? ReadingStatus.belumMulai : chosen;
}

class Book {
  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.totalPages,
    required this.lastPage,
    required this.status,
  });

  final String id;
  final String title;
  final String author;
  final int totalPages;
  final int lastPage;
  final ReadingStatus status;

  double get progress =>
      totalPages <= 0 ? 0 : (lastPage / totalPages).clamp(0.0, 1.0).toDouble();

  /// Dibulatkan ke bawah agar 100% hanya muncul jika benar-benar selesai.
  int get percent =>
      totalPages <= 0 ? 0 : (lastPage * 100 ~/ totalPages).clamp(0, 100).toInt();

  Book withLastPage(int page) {
    return Book(
      id: id,
      title: title,
      author: author,
      totalPages: totalPages,
      lastPage: page,
      status: resolveStatus(page, totalPages, status),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'author': author,
        'totalPages': totalPages,
        'lastPage': lastPage,
        'status': status.name,
      };

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
      totalPages: json['totalPages'] as int,
      lastPage: json['lastPage'] as int,
      status: ReadingStatus.values.byName(json['status'] as String),
    );
  }
}
