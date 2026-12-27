import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/book.dart';
import '../services/book_storage.dart';
import '../widgets/book_progress.dart';
import 'book_form_page.dart';

class BookDetailPage extends StatefulWidget {
  const BookDetailPage({super.key, required this.book});

  final Book book;

  @override
  State<BookDetailPage> createState() => _BookDetailPageState();
}

class _BookDetailPageState extends State<BookDetailPage> {
  final _storage = BookStorage();
  final _formKey = GlobalKey<FormState>();
  final _pageController = TextEditingController();
  late Book _book;

  @override
  void initState() {
    super.initState();
    _book = widget.book;
    _pageController.text = _book.lastPage.toString();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  /// Langsung disimpan agar tidak hilang jika aplikasi ditutup.
  Future<void> _apply(Book book) async {
    await _storage.save(book);
    if (!mounted) return;
    setState(() {
      _book = book;
      _pageController.text = book.lastPage.toString();
    });
  }

  String? _validatePage(String? value) {
    final page = int.tryParse(value ?? '');
    if (page == null || page < 0) return 'Isi angka 0 atau lebih';
    if (page > _book.totalPages) {
      return 'Maksimal ${_book.totalPages} halaman';
    }
    return null;
  }

  Future<void> _updatePage() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    final messenger = ScaffoldMessenger.of(context);
    await _apply(_book.withLastPage(int.parse(_pageController.text)));
    messenger.showSnackBar(
      const SnackBar(content: Text('Halaman terakhir diperbarui')),
    );
  }

  Future<void> _edit() async {
    final updated = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => BookFormPage(book: _book)),
    );
    if (updated != null) await _apply(updated);
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Buku'),
        content: Text('Yakin ingin menghapus "${_book.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await _storage.delete(_book.id);
    if (!mounted) return;
    Navigator.pop(context);
  }

  Widget _info(String label, String value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      subtitle: Text(value, style: Theme.of(context).textTheme.titleMedium),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Buku'),
        actions: [
          IconButton(
            tooltip: 'Ubah',
            icon: const Icon(Icons.edit),
            onPressed: _edit,
          ),
          IconButton(
            tooltip: 'Hapus',
            icon: const Icon(Icons.delete),
            onPressed: _delete,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _info('Judul Buku', _book.title),
            _info('Penulis', _book.author),
            _info('Jumlah Halaman', '${_book.totalPages}'),
            _info('Halaman Terakhir Dibaca', '${_book.lastPage}'),
            _info('Status', _book.status.label),
            BookProgress(book: _book),
            const SizedBox(height: 24),
            Form(
              key: _formKey,
              child: TextFormField(
                controller: _pageController,
                decoration: const InputDecoration(
                  labelText: 'Perbarui halaman terakhir',
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: _validatePage,
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _updatePage,
              child: const Text('Perbarui Halaman'),
            ),
          ],
        ),
      ),
    );
  }
}
