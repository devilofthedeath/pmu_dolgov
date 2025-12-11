import 'Playlist.dart';
import 'PlaybackState.dart';
import 'Song.dart';
import 'Genre.dart';
import 'DurationExtention.dart';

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