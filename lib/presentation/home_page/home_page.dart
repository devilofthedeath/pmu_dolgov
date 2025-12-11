import 'package:flutter/material.dart';
import '../../domain/models/Song.dart';
import '../../domain/models/Playlist.dart';
import '../../domain/models/MusicPlayer.dart';
import '../../domain/models/DurationExtention.dart';
import '../artist_page/artist_page.dart';
part 'song.dart';

class Body extends StatefulWidget {
  const Body({super.key, required this.title});

  final String title;

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),

      body: const SongList(),
    );
  }
}
