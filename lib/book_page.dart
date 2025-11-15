import 'package:book_lib/data_structures.dart';
import 'package:flutter/material.dart';

class BookPage extends StatefulWidget {
  final Book book;

  const BookPage({super.key, required this.book});

  @override
  State<StatefulWidget> createState() => BookPageState(book: book);
}

class BookPageState extends State<BookPage> {
  final Book book;

  BookPageState({required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Book")),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
            child: Text.rich(
              TextSpan(
                text: book.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                width: MediaQuery.sizeOf(context).width / 5 * 2 - 10,
                child: Image.memory(book.coverImageData, fit: BoxFit.cover),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Author: ${book.author}'),
                  Text('ISBN: ${book.isbn}'),
                ],
              ),
            ],
          ),

          Container(
            padding: EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 5.0),
            width: MediaQuery.sizeOf(context).width,
            child: OutlinedButton(onPressed: () {}, //TODO add book to a list function
            child: Text('Add to list')),
          ),

          Container(
            padding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 5.0),
            width: MediaQuery.sizeOf(context).width,
            child: OutlinedButton(
              onPressed: () {}, //TODO Change cover function
              child: Text('Change cover'),
            ),
          ),

          Container(
            padding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 10.0),
            width: MediaQuery.sizeOf(context).width,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple, // Will be replaced by Material You/truePhilipps package
                foregroundColor: Colors.white,
              ),
              onPressed: () {},
              child: Text('Remove book'),
            ),
          ),
        ],
      ),
    );
  }
}
