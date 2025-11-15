import 'package:book_lib/libraryview.dart';
import 'package:book_lib/list_page.dart';
import 'package:book_lib/stats_page.dart';
import 'package:flutter/material.dart';
import 'package:native_widgets/native_widgets.dart';

void main() {
  setup();
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<StatefulWidget> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Book Library';
    return MaterialApp(
      title: appTitle,
      home: Stack(
        children: <Widget>[
          Visibility(
            visible: selectedIndex == 0,
            child: LibraryView(),
          ),
          Visibility(
            visible: selectedIndex == 1,
            child: StatsPage(),
          ),
          Visibility(
            visible: selectedIndex == 2,
            child: ListsPage(),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.all(30),
                child: SizedBox(
                  height: 50,
                  child: NativeSegmentedControlWidget(
                    items: const ["Library", "Statistics", "Lists"],
                    onValueChanged: (int newIndex) {
                      setState(() {
                        selectedIndex = newIndex;
                      });
                    },
                    initialSelectedIndex: selectedIndex,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
