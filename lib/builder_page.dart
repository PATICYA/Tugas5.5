import 'package:flutter/material.dart';
import 'music_list_page.dart';

class GridviewBuilderPage extends StatefulWidget {
  @override
  _GridviewBuilderPageState createState() => _GridviewBuilderPageState();
}

class _GridviewBuilderPageState extends State<GridviewBuilderPage> {
  List<String> playlist = [
    "Pop", "Rock", "Jazz", "K-Pop", "Hip Hop", "EDM",
    "Dangdut", "Indie", "R&B", "Lo-Fi"
  ];

  // warna berbeda tiap item
  List<List<Color>> colors = [
    [Colors.blue, Colors.blueAccent],
    [Colors.red, Colors.redAccent],
    [Colors.orange, Colors.deepOrange],
    [Colors.purple, Colors.deepPurple],
    [Colors.green, Colors.lightGreen],
    [Colors.teal, Colors.cyan],
    [Colors.pink, Colors.pinkAccent],
    [Colors.indigo, Colors.indigoAccent],
    [Colors.brown, Colors.orangeAccent],
    [Colors.grey, Colors.blueGrey],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Playlist Builder"),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        itemCount: playlist.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MusicListPage(
                    genre: playlist[index],
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: colors[index % colors.length],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: colors[index % colors.length][0].withOpacity(0.4),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.album,
                    size: 40,
                    color: Colors.white,
                  ),
                  SizedBox(height: 10),
                  Text(
                    playlist[index],
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}