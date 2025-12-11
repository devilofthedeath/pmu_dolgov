part of 'home_page.dart';


class SongList extends StatelessWidget {
  const SongList({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Playlist<Song>>(
      future: MusicPlayer().loadPlaylist(1),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        final playlist = snapshot.data!;
        return Center(
          child: SingleChildScrollView(
            child: Column(
              children: playlist.songs.map((song) => SongWidget(song)).toList(),
            ),
          ),
        );
      },
    );
  }
}

class SongWidget extends StatefulWidget {
  final Song song;
  final VoidCallback? onLike;

  const SongWidget(this.song, {this.onLike});

  @override
  State<SongWidget> createState() => _SongWidgetState();
}

class _SongWidgetState extends State<SongWidget> {
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.song.liked;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      widget.song.toggleLike();
      widget.onLike?.call();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              _isLiked ? '❤️ Добавлено: ${widget.song.title}'
                  : '🤍 Удалено: ${widget.song.title}'),
          backgroundColor: Colors.deepPurpleAccent,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.only(
            bottom: MediaQuery.of(context).size.height - 100,
            left: 20,
            right: 20,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    void _goToArtistPage(BuildContext context) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ArtistPage(artist: artists[0],),
        ),
      );
    }
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.deepPurple,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          width: 2,
          color: Colors.deepPurpleAccent,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.deepPurple[900],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.deepPurpleAccent),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Image.network(
                    widget.song.image,
                    fit: BoxFit.cover
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.play_arrow,
                    size: 30,
                    color: Colors.white,
                  ),

                ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.song.title,
                  maxLines: 1,
                  style: Theme
                      .of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "${widget.song.artist} • ${widget.song.duration
                      .toReadableString()}", // ← widget.song
                  style: Theme
                      .of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: _isLiked ? IconButton(
                onPressed: _toggleLike,
                key: ValueKey<int>(0),
                icon: Icon(
                  Icons.favorite,
                  color: Colors.red,

                ),
              )
                  : IconButton(
                onPressed: _toggleLike,
                key: ValueKey<int>(1),
                icon: Icon(
                  Icons.favorite_border,
                  color: Colors.white,
                ),

              )
          ),
          IconButton(
            onPressed: () => _goToArtistPage(context),
            icon: const Icon(
              Icons.person_outline,
              color: Colors.white,
            ),
            tooltip: 'Перейти к артисту',
          ),
        ],
      ),
    );
  }
}