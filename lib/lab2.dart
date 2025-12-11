import 'dart:async';

// enum
enum Genre {
  rock,
  rap,
  pop,
  electronic,
  alternative
}

enum PlaybackState {
  playing,
  paused,
  stopped
}

// extension
extension DurationExtention on Duration {
  String toReadableString(){
    if (inHours > 0){
      return '$inHours:${inMinutes.remainder(60)}:${inSeconds.remainder(60)}';
    }

    else if (inMinutes > 0) {
      return '$inMinutes:${inSeconds.remainder(60)}';
    }
    else {
      return '0:${inSeconds}';
    }
  }
}

// class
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
    print('${liked ? '❤️' : '🤍'} $title');
  }
}

// generic class
class Playlist<T extends Song> {
  final int id;
  final String name;
  final List<Song> songs;

  Playlist(this.id, this.name, this.songs);

  void getSongs(){
    print('Playlist: $name');

    // использование анонимной функции
    songs.forEach((Song s) => print(' > ${s.title}'));
  }
}

class MusicPlayer {
  PlaybackState _playbackState = PlaybackState.stopped;
  List<Song>? _songList;
  int _currentSong = 0;

  // Future - типа загрузка плейлисте
  Future<Playlist<Song>> loadPlaylist(int playlistId) async {
    print('Загрузка плейлиста ...');

    // имитация задержки
    await Future.delayed(Duration(seconds: 1));

    final songs = [
      Song(
          id: 1,
          title: 'Хот вилз',
          artist: 'DSPD',
          duration: Duration(minutes: 2, seconds: 52),
          genre: Genre.rock,
          image: 'https://avatars.yandex.net/get-music-content/10129881/f3cf1afc.a.30561322-1/200x200'
      ),
      Song(
          id: 2,
          title: 'Кем я стал',
          artist: 'DSPD',
          duration: Duration(minutes: 2, seconds: 52),
          genre: Genre.rock,
          image: 'https://is1-ssl.mzstatic.com/image/thumb/Music122/v4/ab/ef/13/abef1361-d870-33d6-0ac5-bbf489f89c32/0.jpg/1200x630bb.jpg'
      ),
      Song(
          id: 3,
          title: 'Хот вилз',
          artist: 'DSPD',
          duration: Duration(minutes: 2, seconds: 52),
          genre: Genre.rock,
          image: 'https://avatars.yandex.net/get-music-content/10129881/f3cf1afc.a.30561322-1/200x200'
      ),
      Song(
          id: 4,
          title: 'Кем я стал',
          artist: 'DSPD',
          duration: Duration(minutes: 2, seconds: 52),
          genre: Genre.rock,
          image: 'https://is1-ssl.mzstatic.com/image/thumb/Music122/v4/ab/ef/13/abef1361-d870-33d6-0ac5-bbf489f89c32/0.jpg/1200x630bb.jpg'
      ),
      Song(
          id: 5,
          title: 'Хот вилз',
          artist: 'DSPD',
          duration: Duration(minutes: 2, seconds: 52),
          genre: Genre.rock,
          image: 'https://avatars.yandex.net/get-music-content/10129881/f3cf1afc.a.30561322-1/200x200'
      ),
      Song(
          id: 6,
          title: 'Кем я стал',
          artist: 'DSPD',
          duration: Duration(minutes: 2, seconds: 52),
          genre: Genre.rock,
          image: 'https://is1-ssl.mzstatic.com/image/thumb/Music122/v4/ab/ef/13/abef1361-d870-33d6-0ac5-bbf489f89c32/0.jpg/1200x630bb.jpg'
      ),
      Song(
          id: 7,
          title: 'Хот вилз',
          artist: 'DSPD',
          duration: Duration(minutes: 2, seconds: 52),
          genre: Genre.rock,
          image: 'https://avatars.yandex.net/get-music-content/10129881/f3cf1afc.a.30561322-1/200x200'
      ),
      Song(
          id: 8,
          title: 'Кем я стал',
          artist: 'DSPD',
          duration: Duration(minutes: 2, seconds: 52),
          genre: Genre.rock,
          image: 'https://is1-ssl.mzstatic.com/image/thumb/Music122/v4/ab/ef/13/abef1361-d870-33d6-0ac5-bbf489f89c32/0.jpg/1200x630bb.jpg'
      ),
    ];
    _songList = songs;
    print('Плейлист загружен');
    return Playlist<Song>(playlistId, "DSPD: the greatest hits", songs);
  }

  void play(){
    _playbackState = PlaybackState.playing;
    var song = _songList?[_currentSong];
    print('Сейчас играет: ${song?.title} - ${song?.artist}');
    print('${song?.genre.name}');
    print('${_songList?[_currentSong].duration.toReadableString()}');
  }

  void pause(){
    _playbackState = PlaybackState.paused;
    print('На паузе: ${_songList?[_currentSong].title}');
  }
  void nextSong(){
    if (_songList == null){
      print('Пустой плейлист');
    }
    else if (_currentSong < _songList!.length - 1) {
      print("Включаем следующий трек");
      _currentSong ++;
    }
    else {
      print("Попали в начало плейлиста");
      _currentSong = 0;
    }
    play();
    print('');
  }

  void previousSong(){
    if (_songList == null){
      print('Пустой плейлист');
    }
    else if (_currentSong > 0) {
      print("Включаем предыдущий трек");
      _currentSong --;
    }
    else {
      print("Попали в конец плейлиста");
      _currentSong = _songList!.length - 1;
    }
    play();
    print('');
  }
  void stop() {
    _playbackState = PlaybackState.stopped;
    print('Трек остановлен: ${_songList?[_currentSong].title}');
  }
  void playSong(Song song) {
    print('Сейчас играет: ${song.title} - ${song.artist}');
    print('${song.genre.name}');
    print('${song.duration.toReadableString()}');
  }
}

void main() async {
  print('=== Devil Music ===\n');

  final player = MusicPlayer();

  // Загрузка плейлиста (Future)
  final Playlist<Song> playlist = await player.loadPlaylist(1);
  print('');

  // LOOP
  print('Все песни в плейлисте:');
  for (var i = 0; i < playlist.songs.length; i++) {
    final song = playlist.songs[i];
    print('${i + 1}. ${song.title} - ${song.artist}');
  }
  print('');

  // Воспроизведение первой песни
  player.playSong(playlist.songs[0]);
  print('');

  // Переключение лайка
  playlist.songs[0].toggleLike();
  playlist.songs[0].toggleLike();
  playlist.songs[1].toggleLike();
  playlist.songs[1].toggleLike();
  print('');

  // Воспроизведение через плеер
  player.play();


  // некст и прев треки
  player.nextSong();
  player.nextSong();
  player.nextSong();

  player.previousSong();


  Future.delayed(Duration(seconds: 1), () {
    player.pause();
  });
  print('\n=== Enjoy Devil Music! ===');
}


