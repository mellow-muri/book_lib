import 'package:book_lib/data_structures.dart';
import 'package:flutter/material.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Stats")),
      body: FutureBuilder(
        future: createTestBooks(),
        builder: (BuildContext context, AsyncSnapshot<List<Book>> snapshot) {
          if (snapshot.hasData) {
            var books = snapshot.requireData;
            return Column(
              children: [
                Container(
                  padding: EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 5.0),
                  width: MediaQuery.sizeOf(context).width,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Books:'),
                          Text('Pages:'),
                          Text('Authors:'),
                        ],
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('${books.length}'),
                          Text('XXXXXXXXXXX'),
                          Text('XX authors'),
                        ],
                      ),
                    ],
                  ),
                ),

                Container(
                  padding: EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 5.0),
                  width: MediaQuery.sizeOf(context).width,
                  child: OutlinedButton(
                    onPressed: () {},
                    child: Text('Export stats'),
                  ),
                ),

                Container(
                  padding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 5.0),
                  width: MediaQuery.sizeOf(context).width,
                  child: OutlinedButton(
                    onPressed: () {},
                    child: Text('Backup data'),
                  ),
                ),

                Container(
                  padding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 5.0),
                  width: MediaQuery.sizeOf(context).width,
                  child: OutlinedButton(
                    onPressed: () {},
                    child: Text('Backup data'),
                  ),
                ),

                Container(
                  padding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 10.0),
                  width: MediaQuery.sizeOf(context).width,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors
                          .deepPurple, // Will be replaced by Material You/truePhilipps package
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {},
                    child: Text('Delete everything'),
                  ),
                ),
              ],
            );
          } else {
            return Text('Loading');
          }
        },
      ),
    );
  }
}
