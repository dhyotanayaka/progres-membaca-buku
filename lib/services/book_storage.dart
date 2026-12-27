import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/book.dart';

/// Menyimpan daftar buku sebagai JSON di shared_preferences.
class BookStorage {
  static const _key = 'books';

  Future<List<Book>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((item) => Book.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Menambah buku baru, atau mengganti buku dengan id yang sama.
  Future<void> save(Book book) async {
    final books = await load();
    final index = books.indexWhere((b) => b.id == book.id);
    if (index == -1) {
      books.add(book);
    } else {
      books[index] = book;
    }
    await _write(books);
  }

  Future<void> delete(String id) async {
    final books = await load();
    books.removeWhere((b) => b.id == id);
    await _write(books);
  }

  Future<void> _write(List<Book> books) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode(books.map((b) => b.toJson()).toList()),
    );
  }
}
