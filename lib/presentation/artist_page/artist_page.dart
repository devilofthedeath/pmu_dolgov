import 'package:flutter/material.dart';
import 'package:mpu_labs/domain/models/Genre.dart';
import '../../domain/models/Artist.dart';
import 'artist_info.dart';

var artists = [
  Artist(
      id: 1,
      name: 'DSPD',
      genres: [Genre.alternative, Genre.rock],
      description: 'ПОПАНК ГРУППА ОСНОВАННАЯ В УЛЬЯНОВСКЕ. НЕТ НУ РЯЛЬНО ВАЩЕ ТУТ ДАНЯ НА ГИТАРЕ МОЩНО ДОЛБИТ А ДИМА ДЕЛАЕТ ВИД ЧТО УМЕЕТ ПЕТЬ!!!!',
      image: 'https://sun9-76.userapi.com/s/v1/ig2/zg3ALAu99Prsn0aUIBV4j9XL6nc2zmm8zw-ZZ7OrhjY_ZFSA8SlORhwN93-cH2mwooT7A135PHfWx4igk1qS9qHt.jpg?quality=95&as=32x32,48x48,72x72,108x108,160x160,240x240,360x360,480x480,540x540,640x640,720x720,1080x1080,1280x1280,1440x1440,1920x1920&from=bu&cs=1280x0',
  ),
];

class ArtistPage extends StatefulWidget {
  const ArtistPage({required this.artist});

  final Artist artist;

  @override
  State<ArtistPage> createState() => _ArtistPageState();
}

class _ArtistPageState extends State<ArtistPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text('Карточка исполнителя'),
      ),
      body: ArtistInfo(widget.artist),
    );
  }
}
