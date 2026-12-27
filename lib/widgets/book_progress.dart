import 'package:flutter/material.dart';

import '../models/book.dart';

class BookProgress extends StatelessWidget {
  const BookProgress({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: LinearProgressIndicator(
            value: book.progress,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 12),
        Text('${book.percent}%'),
      ],
    );
  }
}
