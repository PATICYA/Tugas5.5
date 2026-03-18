import 'package:flutter/material.dart';

class GridviewCustomPage extends StatefulWidget {
  @override
  _GridviewCustomPageState createState() => _GridviewCustomPageState();
}

class _GridviewCustomPageState extends State<GridviewCustomPage> {
  List<String> playlist = [
    "Pop", "Rock", "Jazz", "K-Pop", "Hip Hop", "EDM"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Playlist Custom")),
      body: GridView.custom(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        childrenDelegate: SliverChildBuilderDelegate(
          (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: index % 2 == 0 ? Colors.purple : Colors.orange,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  playlist[index],
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            );
          },
          childCount: playlist.length,
        ),
      ),
    );
  }
}
