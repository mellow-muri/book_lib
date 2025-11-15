import 'package:book_lib/book_page.dart';
import 'package:book_lib/data_structures.dart';
import 'package:flutter/material.dart';

class LibraryView extends StatefulWidget {
  const LibraryView({super.key});

  @override
  State<StatefulWidget> createState() => _LibraryViewState();
}

class _LibraryViewState extends State<LibraryView> {
  int booksPerRow = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Library"),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.zoom_out_rounded),
            tooltip: 'Make the books smaller',
            onPressed: booksPerRow != 10
                ? () {
                    setState(() {
                      booksPerRow++;
                    });
                  }
                : null,
          ),
          IconButton(
            icon: const Icon(Icons.zoom_out_map_rounded),
            tooltip: 'Reset the book size',
            onPressed: booksPerRow != 3
                ? () {
                    setState(() {
                      booksPerRow = 3;
                    });
                  }
                : null,
          ),
          IconButton(
            icon: const Icon(Icons.zoom_in_rounded),
            tooltip: 'Filter',
            onPressed: booksPerRow > 1
                ? () {
                    setState(() {
                      booksPerRow--;
                    });
                  }
                : null,
          ),
          IconButton(
            icon: const Icon(Icons.format_size_rounded),
            tooltip: 'Show/Hide Book titles',
            onPressed: () {
              //TODO Show/Hide Book titles function
            },
          ),
          IconButton(
            icon: const Icon(Icons.filter_alt),
            tooltip: 'Filter',
            onPressed: () {
              //TODO filter/sort function
            },
          ),
        ],
      ),
      body: Column(
        children: [
          FutureBuilder(
            future: createTestBooks(),
            builder:
                (BuildContext context, AsyncSnapshot<List<Book>> snapshot) {
                  if (snapshot.hasData) {
                    return Expanded(
                      child: BookListView(
                        books: snapshot.requireData,
                        booksPerRow: booksPerRow,
                      ),
                    );
                  } else {
                    return Text('Loading');
                  }
                },
          ),
        ],
      ),
    );
  }
}

class BookListView extends StatelessWidget {
  final List<Book> books;
  final int booksPerRow;
  const BookListView({
    super.key,
    required this.books,
    required this.booksPerRow,
  });

  @override
  Widget build(BuildContext context) {
    final grid = GridView.builder(
      key: ValueKey<int>(booksPerRow),
      padding: const EdgeInsets.symmetric(horizontal: 5),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: booksPerRow,
        childAspectRatio: 5 / 8,
        mainAxisSpacing: 10,
        crossAxisSpacing: 0,
      ),
      itemCount: books.length,
      itemBuilder: (context, index) => BookListViewEntry(book: books[index]),
    );

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 600),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,

      layoutBuilder: (currentChild, previousChildren) {
        return Stack(
          alignment: Alignment.topCenter,
          children: [
            ...previousChildren,
            if (currentChild != null) currentChild,
          ],
        );
      },

      transitionBuilder: (child, animation) {
        final offsetAnimation = Tween<Offset>(
          begin: const Offset(0, 0.02),
          end: Offset.zero,
        ).animate(animation);
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: offsetAnimation, child: child),
        );
      },
      child: grid,
    );
  }
}

class BookListViewEntry extends StatelessWidget {
  final Book book;

  const BookListViewEntry({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => BookPage(book: book))
        );
      },
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: Image.memory(book.coverImageData, fit: BoxFit.cover)),
          Center(child: Text(book.title)),
        ],
      ),
    );
  }
}
