import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/book.dart';

/// Form tambah (book == null) dan ubah. Hasilnya dikirim lewat Navigator.pop.
class BookFormPage extends StatefulWidget {
  const BookFormPage({super.key, this.book});

  final Book? book;

  @override
  State<BookFormPage> createState() => _BookFormPageState();
}

class _BookFormPageState extends State<BookFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _author;
  late final TextEditingController _totalPages;
  late final TextEditingController _lastPage;
  late ReadingStatus _status;

  @override
  void initState() {
    super.initState();
    final book = widget.book;
    _title = TextEditingController(text: book?.title ?? '');
    _author = TextEditingController(text: book?.author ?? '');
    _totalPages = TextEditingController(text: book?.totalPages.toString() ?? '');
    _lastPage = TextEditingController(text: book?.lastPage.toString() ?? '0');
    _status = book?.status ?? ReadingStatus.belumMulai;
  }

  @override
  void dispose() {
    _title.dispose();
    _author.dispose();
    _totalPages.dispose();
    _lastPage.dispose();
    super.dispose();
  }

  void _onPagesChanged(String _) {
    final total = int.tryParse(_totalPages.text);
    final last = int.tryParse(_lastPage.text);
    if (total == null || last == null) return;
    setState(() => _status = resolveStatus(last, total, _status));
  }

  void _onStatusChanged(ReadingStatus? value) {
    if (value == null) return;
    setState(() {
      _status = value;
      if (value == ReadingStatus.belumMulai) {
        _lastPage.text = '0';
      } else if (value == ReadingStatus.selesai) {
        _lastPage.text = _totalPages.text;
      }
    });
  }

  String? _required(String? value) {
    return value == null || value.trim().isEmpty ? 'Wajib diisi' : null;
  }

  String? _validateTotal(String? value) {
    final total = int.tryParse(value ?? '');
    if (total == null || total <= 0) return 'Isi angka lebih dari 0';
    return null;
  }

  String? _validateLast(String? value) {
    final last = int.tryParse(value ?? '');
    if (last == null || last < 0) return 'Isi angka 0 atau lebih';
    final total = int.tryParse(_totalPages.text);
    if (total != null && last > total) {
      return 'Tidak boleh melebihi jumlah halaman';
    }
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final total = int.parse(_totalPages.text);
    final last = int.parse(_lastPage.text);
    Navigator.pop(
      context,
      Book(
        id: widget.book?.id ??
            DateTime.now().microsecondsSinceEpoch.toString(),
        title: _title.text.trim(),
        author: _author.text.trim(),
        totalPages: total,
        lastPage: last,
        status: resolveStatus(last, total, _status),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.book == null ? 'Tambah Buku' : 'Ubah Buku'),
      ),
      body: Form(
        key: _formKey,
        // SingleChildScrollView menjaga semua field tetap ada saat divalidasi.
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _title,
                decoration: const InputDecoration(labelText: 'Judul Buku'),
                textCapitalization: TextCapitalization.words,
                validator: _required,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _author,
                decoration: const InputDecoration(labelText: 'Penulis'),
                textCapitalization: TextCapitalization.words,
                validator: _required,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _totalPages,
                decoration: const InputDecoration(labelText: 'Jumlah Halaman'),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: _onPagesChanged,
                validator: _validateTotal,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _lastPage,
                decoration: const InputDecoration(
                  labelText: 'Halaman Terakhir Dibaca',
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: _onPagesChanged,
                validator: _validateLast,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<ReadingStatus>(
                // Key membuat dropdown ikut berubah saat status berubah otomatis.
                key: ValueKey(_status),
                initialValue: _status,
                decoration: const InputDecoration(labelText: 'Status'),
                items: [
                  for (final status in ReadingStatus.values)
                    DropdownMenuItem(value: status, child: Text(status.label)),
                ],
                onChanged: _onStatusChanged,
              ),
              const SizedBox(height: 24),
              FilledButton(onPressed: _submit, child: const Text('Simpan')),
            ],
          ),
        ),
      ),
    );
  }
}
