import 'package:flutter/material.dart';

import 'pages/book_list_page.dart';

void main() {
  runApp(const ReadingProgressApp());
}

class ReadingProgressApp extends StatelessWidget {
  const ReadingProgressApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Progres Membaca Buku',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const BookListPage(),
    );
  }
}
