import 'package:flutter/material.dart';

import '../../explore/application/game_controller.dart';
import '../domain/istanbul_place.dart';
import 'place_model_viewer_screen.dart';

class PlaceDetailScreen extends StatelessWidget {
  const PlaceDetailScreen({super.key, required this.game, required this.place});
  final GameController game;
  final IstanbulPlace place;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: game,
      builder: (context, _) {
        final visited = game.isPlaceVisited(place.id);
        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 280,
                pinned: true,
                foregroundColor: Colors.white,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    place.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      shadows: [Shadow(color: Colors.black54, blurRadius: 8)],
                    ),
                  ),
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        place.heroImageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) =>
                            const ColoredBox(color: Color(0xFFFFC56B)),
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.transparent, Color(0xBB3D220F)],
                            begin: Alignment.center,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _InfoChip(icon: place.icon, label: place.area),
                      const SizedBox(height: 18),
                      Text(
                        place.description,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Color(0xFF4B3325),
                          height: 1.55,
                        ),
                      ),
                      const SizedBox(height: 22),
                      const Text(
                        'Ziyaret önerisi',
                        style: TextStyle(
                          color: Color(0xFF3D220F),
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _TipCard(text: place.visitTip),
                      const SizedBox(height: 24),
                      const Text(
                        'Fotoğraflar',
                        style: TextStyle(
                          color: Color(0xFF3D220F),
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 168,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: place.galleryImageUrls.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 12),
                          itemBuilder: (_, index) => ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: SizedBox(
                              width: 230,
                              child: Image.network(
                                place.galleryImageUrls[index],
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) =>
                                    const ColoredBox(color: Color(0xFFFFE7BD)),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Fotoğraflar Wikimedia Commons kaynaklıdır.',
                        style: TextStyle(
                          color: Color(0xFF855D40),
                          fontSize: 11,
                        ),
                      ),
                      if (place.model3dUrl != null) ...[
                        const SizedBox(height: 26),
                        const Text(
                          '3D incele',
                          style: TextStyle(
                            color: Color(0xFF3D220F),
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _ModelCard(
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  PlaceModelViewerScreen(place: place),
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 28),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: visited
                              ? null
                              : () => game.visitPlace(place.id, place.points),
                          icon: Icon(
                            visited
                                ? Icons.check_rounded
                                : Icons.add_location_alt_rounded,
                          ),
                          label: Text(
                            visited
                                ? 'Ziyaret kaydedildi'
                                : 'Ziyaret ettim · +${place.points} puan',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});
  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
    decoration: BoxDecoration(
      color: const Color(0xFFFFE7BD),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: const Color(0xFFE87920)),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF9E4112),
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    ),
  );
}

class _TipCard extends StatelessWidget {
  const _TipCard({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: const Color(0xFFFFF0D9),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: const Color(0xFFF2C68D)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.lightbulb_rounded, color: Color(0xFFE87920)),
        const SizedBox(width: 11),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Color(0xFF4B3325), height: 1.4),
          ),
        ),
      ],
    ),
  );
}

class _ModelCard extends StatelessWidget {
  const _ModelCard({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: const Color(0xFFFFE7BD),
    borderRadius: BorderRadius.circular(18),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFFE87920),
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(Icons.view_in_ar_rounded, color: Colors.white),
            ),
            const SizedBox(width: 13),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Modeli farklı açılardan incele',
                    style: TextStyle(
                      color: Color(0xFF3D220F),
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Sürükle, döndür ve yakınlaştır.',
                    style: TextStyle(color: Color(0xFF855D40), fontSize: 13),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_rounded, color: Color(0xFFE87920)),
          ],
        ),
      ),
    ),
  );
}
