import 'package:flutter/material.dart';
import '../../lab2.dart';
part 'songs.dart';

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
