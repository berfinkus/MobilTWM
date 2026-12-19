import 'package:flutter/material.dart';

import '../../explore/application/game_controller.dart';
import '../domain/istanbul_place.dart';
import 'place_detail_screen.dart';

class IstanbulRegionScreen extends StatelessWidget {
  const IstanbulRegionScreen({
    super.key,
    required this.game,
    required this.title,
    required this.subtitle,
    required this.places,
  });

  final GameController game;
  final String title;
  final String subtitle;
  final List<IstanbulPlace> places;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: game,
      builder: (context, _) => Scaffold(
        appBar: AppBar(title: Text(title)),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: Color(0xFF3D220F),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: const TextStyle(color: Color(0xFF855D40), height: 1.45),
            ),
            const SizedBox(height: 24),
            ...places.map(
              (place) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _PlaceCard(
                  place: place,
                  visited: game.isPlaceVisited(place.id),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          PlaceDetailScreen(game: game, place: place),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceCard extends StatelessWidget {
  const _PlaceCard({
    required this.place,
    required this.visited,
    required this.onTap,
  });
  final IstanbulPlace place;
  final bool visited;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(22),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Ink(
        height: 178,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFF2C68D), width: 1.5),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(20),
              ),
              child: SizedBox(
                width: 128,
                height: double.infinity,
                child: _PlaceImage(url: place.heroImageUrl),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            place.name,
                            style: const TextStyle(
                              color: Color(0xFF3D220F),
                              fontWeight: FontWeight.w900,
                              fontSize: 18,
                            ),
                          ),
                        ),
                        if (visited)
                          const Icon(
                            Icons.verified_rounded,
                            color: Color(0xFF45A36D),
                            size: 20,
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      place.area,
                      style: const TextStyle(
                        color: Color(0xFFE87920),
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      place.shortDescription,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF855D40),
                        height: 1.3,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Icon(
                          place.icon,
                          size: 17,
                          color: const Color(0xFFE87920),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          visited ? 'Ziyaret edildi' : '+${place.points} puan',
                          style: const TextStyle(
                            color: Color(0xFF9E4112),
                            fontWeight: FontWeight.w900,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _PlaceImage extends StatelessWidget {
  const _PlaceImage({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) => Image.network(
    url,
    fit: BoxFit.cover,
    errorBuilder: (_, _, _) => const ColoredBox(
      color: Color(0xFFFFE7BD),
      child: Center(
        child: Icon(Icons.image_outlined, color: Color(0xFFE87920), size: 35),
      ),
    ),
  );
}
