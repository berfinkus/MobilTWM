import 'package:flutter/material.dart';

import '../application/game_controller.dart';
import '../domain/city.dart';
import 'city_selection_screen.dart';
import 'route_journey_screen.dart';

const _background = Color(0xFF211007);
const _panel = Color(0xFF3A1D0B);
const _panelLight = Color(0xFF5B2B0F);
const _gold = Color(0xFFE9A33A);
const _goldLight = Color(0xFFFFD777);
const _cream = Color(0xFFFFF2D9);
const _mutedCream = Color(0xFFD7B98A);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.game});

  final GameController game;

  void _openCity(BuildContext context, City city) {
    game.selectCity(city);
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => RouteJourneyScreen(game: game)),
    );
  }

  void _openRoutes(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => CitySelectionScreen(game: game)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: game,
      builder: (context, _) => Scaffold(
        backgroundColor: _background,
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
            children: [
              _PlayerPanel(
                points: game.points,
                completedRoutes: game.completedRoutes,
              ),
              const SizedBox(height: 18),
              _ActiveRoutePanel(
                game: game,
                onTap: () {
                  if (game.hasActiveRoute && !game.isRouteComplete) {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => RouteJourneyScreen(game: game),
                      ),
                    );
                  } else {
                    _openRoutes(context);
                  }
                },
              ),
              const SizedBox(height: 22),
              const Text(
                'KEŞFEDİLECEK ŞEHİRLER',
                style: TextStyle(
                  color: _goldLight,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.1,
                ),
              ),
              const SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: .96,
                ),
                itemCount: cities.length,
                itemBuilder: (context, index) => _CitySlot(
                  city: cities[index],
                  onTap: () => _openCity(context, cities[index]),
                ),
              ),
              const SizedBox(height: 18),
              _QuestPanel(completedRoutes: game.completedRoutes),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () => _openRoutes(context),
                icon: const Icon(Icons.map_rounded),
                label: const Text('TÜM ROTALARI GÖR'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlayerPanel extends StatelessWidget {
  const _PlayerPanel({required this.points, required this.completedRoutes});
  final int points;
  final int completedRoutes;

  @override
  Widget build(BuildContext context) {
    return _GamePanel(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _gold,
              border: Border.all(color: _goldLight, width: 3),
            ),
            alignment: Alignment.center,
            child: const Text(
              '01',
              style: TextStyle(
                color: _background,
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TWM GEZGİNİ',
                  style: TextStyle(
                    color: _cream,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 7),
                ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  child: LinearProgressIndicator(
                    value: .28,
                    minHeight: 8,
                    backgroundColor: Color(0xFF201006),
                    color: _gold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Seviye 1 · İlk keşfine hazır',
                  style: TextStyle(color: _mutedCream, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            children: [
              const Icon(
                Icons.monetization_on_rounded,
                color: _goldLight,
                size: 22,
              ),
              Text(
                '$points',
                style: const TextStyle(
                  color: _cream,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                '$completedRoutes rota',
                style: const TextStyle(color: _mutedCream, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActiveRoutePanel extends StatelessWidget {
  const _ActiveRoutePanel({required this.game, required this.onTap});
  final GameController game;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final city = game.selectedCity;
    final active = city != null && !game.isRouteComplete;
    final title = active ? city.routeName : 'İlk rotanı seç';
    final detail = active
        ? '${city.name} · ${game.completedStops}/${city.stops.length} durak tamamlandı'
        : 'Bir şehir kartına dokun ve maceraya başla.';
    return _GamePanel(
      onTap: onTap,
      padding: const EdgeInsets.all(18),
      child: Stack(
        children: [
          const Positioned(
            right: 2,
            top: -2,
            child: Icon(
              Icons.explore_rounded,
              color: Color(0x22FFE9B0),
              size: 105,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'AKTİF MACERA',
                style: TextStyle(
                  color: _goldLight,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.1,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 17),
              Text(
                title,
                style: const TextStyle(
                  color: _cream,
                  fontWeight: FontWeight.w900,
                  fontSize: 25,
                  height: 1.05,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                detail,
                style: const TextStyle(color: _mutedCream, height: 1.35),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  const _RouteBadge(icon: Icons.directions_walk_rounded),
                  const Expanded(
                    child: Divider(
                      color: Color(0xFFBC6B27),
                      indent: 7,
                      endIndent: 7,
                    ),
                  ),
                  const _RouteBadge(icon: Icons.directions_boat_rounded),
                  const Expanded(
                    child: Divider(
                      color: Color(0xFFBC6B27),
                      indent: 7,
                      endIndent: 7,
                    ),
                  ),
                  _RouteBadge(
                    icon: active
                        ? Icons.navigation_rounded
                        : Icons.lock_open_rounded,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'DOKUN VE AÇ  →',
                  style: TextStyle(
                    color: _goldLight,
                    fontWeight: FontWeight.w900,
                    fontSize: 11,
                    letterSpacing: .7,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RouteBadge extends StatelessWidget {
  const _RouteBadge({required this.icon});
  final IconData icon;
  @override
  Widget build(BuildContext context) => Container(
    width: 37,
    height: 37,
    decoration: BoxDecoration(
      color: const Color(0xFF241106),
      border: Border.all(color: _gold, width: 1.5),
      shape: BoxShape.circle,
    ),
    child: Icon(icon, color: _goldLight, size: 19),
  );
}

class _CitySlot extends StatelessWidget {
  const _CitySlot({required this.city, required this.onTap});
  final City city;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _GamePanel(
      onTap: onTap,
      padding: const EdgeInsets.all(12),
      child: Stack(
        children: [
          Positioned(
            right: -9,
            top: -8,
            child: Icon(city.icon, color: const Color(0x335D2B0C), size: 89),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: city.cardColor,
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(color: _goldLight),
                ),
                child: Icon(city.icon, color: _background, size: 23),
              ),
              const Spacer(),
              Text(
                city.name,
                style: const TextStyle(
                  color: _cream,
                  fontWeight: FontWeight.w900,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                city.stops.length == 3 ? '3 DURAK · AÇIK' : 'ROTA HAZIR',
                style: const TextStyle(
                  color: _mutedCream,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuestPanel extends StatelessWidget {
  const _QuestPanel({required this.completedRoutes});
  final int completedRoutes;
  @override
  Widget build(BuildContext context) => _GamePanel(
    padding: const EdgeInsets.all(15),
    child: Row(
      children: [
        const Icon(
          Icons.workspace_premium_rounded,
          color: _goldLight,
          size: 34,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'GÜNLÜK GÖREV',
                style: TextStyle(
                  color: _goldLight,
                  fontWeight: FontWeight.w900,
                  fontSize: 11,
                  letterSpacing: .8,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                completedRoutes == 0
                    ? 'Bir rota tamamla ve ilk rozetini kazan.'
                    : 'Yeni bir rota seçerek gezginliğini sürdür.',
                style: const TextStyle(color: _cream, height: 1.35),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _GamePanel extends StatelessWidget {
  const _GamePanel({required this.child, required this.padding, this.onTap});
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _panel,
      borderRadius: BorderRadius.circular(19),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(19),
        child: Ink(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: _gold, width: 1.4),
            gradient: const LinearGradient(
              colors: [_panelLight, _panel],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x88000000),
                blurRadius: 9,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}
