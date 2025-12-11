// data/interfaces/music_api.dart
import 'package:mpu_labs/domain/models/Song.dart';

import '../../domain/models/Artist.dart';

abstract class MusicApi {
  Future<List<Song>> searchTracks(String query);
  Future<List<Artist>> searchArtists(String query);
}