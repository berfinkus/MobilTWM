import 'package:flutter/material.dart';

import '../../istanbul/domain/istanbul_place.dart';
import '../../istanbul/presentation/istanbul_region_screen.dart';
import '../application/game_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.game});
  final GameController game;

  void _openRegion(
    BuildContext context, {
    required String title,
    required String subtitle,
    required List<IstanbulPlace> places,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => IstanbulRegionScreen(
          game: game,
          title: title,
          subtitle: subtitle,
          places: places,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: game,
    builder: (context, _) => Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          children: [
            Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE5C1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(
                    Icons.explore_rounded,
                    color: Color(0xFFE87920),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'TWM · Travel With Me',
                        style: TextStyle(
                          color: Color(0xFF3D220F),
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Keşif günlüğün',
                        style: TextStyle(color: Color(0xFF855D40)),
                      ),
                    ],
                  ),
                ),
                _PointsBadge(points: game.points),
              ],
            ),
            const SizedBox(height: 30),
            const Text(
              'İstanbul seni bekliyor',
              style: TextStyle(
                color: Color(0xFF3D220F),
                fontSize: 31,
                fontWeight: FontWeight.w900,
                height: 1.05,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Bölgeleri seç, hikâyeleri keşfet ve ziyaretlerini günlüğüne ekle.',
              style: TextStyle(
                color: Color(0xFF855D40),
                fontSize: 15,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 24),
            _FeatureCard(
              key: const Key('adalar-feature'),
              imageUrl: buyukadaPierImage,
              onTap: () => _openRegion(
                context,
                title: 'Adalar',
                subtitle:
                    'Vapurla Büyükada’ya geç, iskele ve Aya Yorgi rotasını kendi hızında keşfet.',
                places: adalarPlaces,
              ),
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                const Text(
                  'Keşif bölgeleri',
                  style: TextStyle(
                    color: Color(0xFF3D220F),
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const Spacer(),
                Text(
                  '${game.visitedPlaces} yer gezildi',
                  style: const TextStyle(
                    color: Color(0xFFE87920),
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _RegionCard(
              key: const Key('adalar-region'),
              icon: Icons.directions_boat_filled_rounded,
              title: 'Adalar',
              subtitle: 'Büyükada · 3 keşif noktası',
              tag: 'Vapur rotası',
              color: const Color(0xFFEF8440),
              onTap: () => _openRegion(
                context,
                title: 'Adalar',
                subtitle:
                    'Vapurla Büyükada’ya geç, iskele ve Aya Yorgi rotasını kendi hızında keşfet.',
                places: adalarPlaces,
              ),
            ),
            const SizedBox(height: 13),
            _RegionCard(
              key: const Key('uskudar-region'),
              icon: Icons.account_balance_rounded,
              title: 'Üsküdar',
              subtitle: 'Kız Kulesi · 3D inceleme var',
              tag: 'Boğaz hikâyesi',
              color: const Color(0xFFC65B30),
              onTap: () => _openRegion(
                context,
                title: 'Üsküdar',
                subtitle:
                    'Salacak sahilinden Boğaz’ı izle, Kız Kulesi’ni yakından tanı.',
                places: uskudarPlaces,
              ),
            ),
            const SizedBox(height: 23),
            const _ProgressNote(),
          ],
        ),
      ),
    ),
  );
}

class _PointsBadge extends StatelessWidget {
  const _PointsBadge({required this.points});
  final int points;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
    decoration: BoxDecoration(
      color: const Color(0xFF3D220F),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.auto_awesome_rounded,
          color: Color(0xFFFFC65A),
          size: 17,
        ),
        const SizedBox(width: 5),
        Text(
          '$points',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    ),
  );
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({super.key, required this.imageUrl, required this.onTap});
  final String imageUrl;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: const Color(0xFFE87920),
    borderRadius: BorderRadius.circular(27),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 260,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) =>
                  const ColoredBox(color: Color(0xFFE87920)),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0x007E2E08), Color(0xCC4D1D08)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            const Positioned(
              left: 18,
              top: 18,
              child: _MiniLabel(label: 'BUGÜNKÜ ÖNERİ'),
            ),
            const Positioned(
              left: 20,
              right: 20,
              bottom: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Büyükada'da bir gün",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Vapur, iskele, manzara ve Aya Yorgi tepesi.',
                    style: TextStyle(color: Color(0xFFFFE7C7), height: 1.3),
                  ),
                  SizedBox(height: 14),
                  Row(
                    children: [
                      Icon(Icons.arrow_forward_rounded, color: Colors.white),
                      SizedBox(width: 6),
                      Text(
                        'Adalar’ı keşfet',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _MiniLabel extends StatelessWidget {
  const _MiniLabel({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: .9),
      borderRadius: BorderRadius.circular(30),
    ),
    child: Text(
      label,
      style: const TextStyle(
        color: Color(0xFF9E4112),
        fontSize: 10,
        fontWeight: FontWeight.w900,
        letterSpacing: .7,
      ),
    ),
  );
}

class _RegionCard extends StatelessWidget {
  const _RegionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.color,
    required this.onTap,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final String tag;
  final Color color;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(21),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(21),
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(21),
          border: Border.all(color: const Color(0xFFF1D0A6)),
        ),
        child: Row(
          children: [
            Container(
              width: 53,
              height: 53,
              decoration: BoxDecoration(
                color: color.withValues(alpha: .14),
                borderRadius: BorderRadius.circular(17),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xFF3D220F),
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF855D40),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _MiniLabel(label: tag),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Color(0xFFE87920),
              size: 17,
            ),
          ],
        ),
      ),
    ),
  );
}

class _ProgressNote extends StatelessWidget {
  const _ProgressNote();
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: const Color(0xFFFFE8BF),
      borderRadius: BorderRadius.circular(18),
    ),
    child: const Row(
      children: [
        Icon(Icons.workspace_premium_rounded, color: Color(0xFFE87920)),
        SizedBox(width: 11),
        Expanded(
          child: Text(
            'Her ziyaret puan kazandırır. Yeni İstanbul bölgeleri yakında açılacak.',
            style: TextStyle(color: Color(0xFF67401F), height: 1.35),
          ),
        ),
      ],
    ),
  );
}
