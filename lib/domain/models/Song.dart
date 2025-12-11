import 'package:flutter/material.dart';
import 'Genre.dart';

class Song {
  final int id;
  final String title;
  final String artist;
  final Duration duration;
  final Genre genre;
  final String image;
  bool liked;

  Song({
    required this.id,
    required this.title,
    required this.artist,
    required this.duration,
    required this.genre,
    required this.image,
    this.liked = false,
  });

  void toggleLike(){
    liked = !liked;
  }
}