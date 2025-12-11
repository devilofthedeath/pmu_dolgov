import 'Song.dart';

class Playlist<T extends Song> {
  final int id;
  final String name;
  final List<Song> songs;

  Playlist(this.id, this.name, this.songs);
}