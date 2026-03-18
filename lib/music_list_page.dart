import 'package:flutter/material.dart';

class MusicListPage extends StatelessWidget {
  final String genre;

  const MusicListPage({super.key, required this.genre});

  @override
  Widget build(BuildContext context) {
    // Data lagu sederhana
    Map<String, List<String>> musicData = {
      "Pop": ["Lagu Pop 1", "Lagu Pop 2", "Lagu Pop 3"],
      "Rock": ["Rock 1", "Rock 2"],
      "Jazz": ["Jazz 1", "Jazz 2"],
      "K-Pop": ["BTS - Dynamite", "Blackpink - Pink Venom"],
      "Hip Hop": ["HipHop 1", "HipHop 2"],
      "EDM": ["EDM 1", "EDM 2"],
      "Dangdut": ["Via Vallen - Sayang", "Nella Kharisma"],
      "Indie": ["Hindia - Secukupnya", "Pamungkas - To The Bone"],
    };

    List<String> songs = musicData[genre] ?? ["Tidak ada lagu"];

    return Scaffold(
      appBar: AppBar(
        title: Text("Playlist $genre"),
      ),
      body: ListView.builder(
        itemCount: songs.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.music_note),
            title: Text(songs[index]),
            subtitle: Text("Artist ${index + 1}"),
          );
        },
      ),
    );
  }
}
