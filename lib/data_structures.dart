import 'package:flutter/services.dart';

class Book {
  String title;
  String author;
  String isbn;
  Uint8List coverImageData;

  Book({required this.title, required this.author, required this.isbn, required this.coverImageData});
}

Future<Book> createTestBook() async {
  var rawCoverImageData = await rootBundle.load("assets/defaultcover.png");
  return Book(
    title: "Title",
    author: "Lorem",
    isbn: "1",
    coverImageData: Uint8List.fromList(rawCoverImageData.buffer.asInt8List())
  );
}

Future<List<Book>> createTestBooks() async {
  var book = await createTestBook();
  return List.filled(100, book);
}