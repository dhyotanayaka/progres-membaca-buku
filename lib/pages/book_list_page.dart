import 'package:flutter/material.dart';

import '../models/book.dart';
import '../services/book_storage.dart';
import '../widgets/book_progress.dart';
import 'book_detail_page.dart';
import 'book_form_page.dart';

class BookListPage extends StatefulWidget {
  const BookListPage({super.key});

  @override
  State<BookListPage> createState() => _BookListPageState();
}

class _BookListPageState extends State<BookListPage> {
  final _storage = BookStorage();
  List<Book> _books = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final books = await _storage.load();
    if (!mounted) return;
    setState(() {
      _books = books;
      _loading = false;
    });
  }

  Future<void> _addBook() async {
    final book = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const BookFormPage()),
    );
    if (book == null) return;
    await _storage.save(book);
    await _reload();
  }

  Future<void> _openDetail(Book book) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => BookDetailPage(book: book)),
    );
    await _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Progres Membaca Buku')),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addBook,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Buku'),
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_books.isEmpty) {
      return const Center(child: Text('Belum ada data buku'));
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
      itemCount: _books.length,
      itemBuilder: (context, index) {
        final book = _books[index];
        return Card(
          child: ListTile(
            title: Text(book.title),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${book.author} • ${book.status.label}'),
                const SizedBox(height: 8),
                BookProgress(book: book),
              ],
            ),
            onTap: () => _openDetail(book),
          ),
        );
      },
    );
  }
}
