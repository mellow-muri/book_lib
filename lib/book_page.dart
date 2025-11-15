import 'package:book_lib/data_structures.dart';
import 'package:flutter/material.dart';

class BookPage extends StatelessWidget {
  final Book book;

  const BookPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Book")),
      body: Column(
        children: [
          Text(book.title),
          Row(
            children: [
              Expanded(
                child: Image.memory(book.coverImageData, fit: BoxFit.cover),
              ),
              Column(
                children: [
                  Text('Author: ${book.author}'),
                  Text('ISBN: ${book.isbn}'),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
