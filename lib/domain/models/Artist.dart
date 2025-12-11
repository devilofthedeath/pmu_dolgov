import 'Genre.dart';

class Artist {
  final int id;
  final String name;
  final List<Genre> genres;
  final String image;
  final String description;
  bool subscribed;

  Artist({
    required this.id,
    required this.name,
    required this.genres,
    required this.image,
    required this.description,
    this.subscribed = false,
  });

  void toggleSubscribe(){
    subscribed = !subscribed;
  }
}