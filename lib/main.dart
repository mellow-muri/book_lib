import 'package:book_lib/libraryview.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Book Library';
    return MaterialApp(
      title: appTitle,
      home: LibraryView()
    );
  }
}
