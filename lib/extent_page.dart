import 'package:flutter/material.dart';

class GridviewExtentPage extends StatefulWidget {
  @override
  _GridviewExtentPageState createState() => _GridviewExtentPageState();
}

class _GridviewExtentPageState extends State<GridviewExtentPage> {
  List<String> playlist = [
    "Pop", "Rock", "Jazz", "K-Pop", "Hip Hop", "EDM"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Playlist Extent")),
      body: GridView.extent(
        maxCrossAxisExtent: 150,
        padding: EdgeInsets.all(16),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        children: playlist.map((item) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                item,
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
