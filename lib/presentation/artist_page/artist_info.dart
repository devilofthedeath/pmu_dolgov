import 'package:flutter/material.dart';
import '../../domain/models/Artist.dart';
import 'package:mpu_labs/presentation/artist_page/artist_page.dart';

class ArtistInfo extends StatefulWidget {
  final Artist artist;
  final VoidCallback? onSubscribed;

  const ArtistInfo(this.artist, {this.onSubscribed});

  @override
  State<ArtistInfo> createState() => _ArtistInfoState();
}

class _ArtistInfoState extends State<ArtistInfo> {
  bool _isSubscribed = false;

  @override
  void initState() {
    super.initState();
    _isSubscribed = widget.artist.subscribed;
  }

  void _toggleSubscribe() {
    setState(() {
      _isSubscribed = !_isSubscribed;
      widget.artist.toggleSubscribe();
      widget.onSubscribed?.call();

      // Снэкбар
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isSubscribed
                ? '✅ Вы подписались на ${widget.artist.name}'
                : '❌ Вы отписались от ${widget.artist.name}',
          ),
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
    return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.deepPurple[800],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.deepPurpleAccent, width: 1),
        ),
        child: Column(

          children: [

            // Аватар артиста
            Image.network(
                widget.artist.image,

            ),
            const SizedBox(width: 16),

            // Информация
            Expanded(
              child: Row (
                children: [
                  // Кнопка подписки
                  Column(
                    children: [
                      IconButton(
                        onPressed: _toggleSubscribe,
                        icon: Icon(
                          _isSubscribed ? Icons.check_circle : Icons.add_circle_outline,
                          color: _isSubscribed ? Colors.green : Colors.white,
                          size: 30,
                        ),
                        tooltip: _isSubscribed ? 'Отписаться' : 'Подписаться',
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        widget.artist.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 4),

                      // Жанры
                      Text(
                        widget.artist.genres.map((g) => g.name).join(', '),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 18,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ),

            ),
          ],
        ),
    );
  }
}