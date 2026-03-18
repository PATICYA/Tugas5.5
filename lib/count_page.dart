import 'package:flutter/material.dart';

class GridviewCountPage extends StatefulWidget {
  @override
  _GridviewCountPageState createState() => _GridviewCountPageState();
}

class _GridviewCountPageState extends State<GridviewCountPage> {
  List<String> playlist = [
    "Pop", "Rock", "Jazz", "K-Pop", "Hip Hop", "EDM"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Playlist Count")),
      body: GridView.count(
        crossAxisCount: 3,
        padding: EdgeInsets.all(16),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        children: playlist.map((item) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.green,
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
