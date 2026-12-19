import 'package:flutter/material.dart';

import '../application/game_controller.dart';
import '../domain/city.dart';
import 'island_exploration_screen.dart';

const _orange = Color(0xFFE87920);
const _orangeDark = Color(0xFF9E4112);
const _ink = Color(0xFF3D220F);
const _muted = Color(0xFF855D40);

class RouteJourneyScreen extends StatelessWidget {
  const RouteJourneyScreen({super.key, required this.game});
  final GameController game;

  @override
  Widget build(BuildContext context) {
    final city = game.selectedCity!;
    return AnimatedBuilder(
      animation: game,
      builder: (context, _) {
        final complete = game.isRouteComplete;
        return Scaffold(
          appBar: AppBar(title: Text(city.name)),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              children: [
                Text(
                  city.routeName,
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 28,
                    height: 1.05,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  city.routeDescription,
                  style: const TextStyle(color: _muted, height: 1.4),
                ),
                const SizedBox(height: 18),
                _AdventureMap(city: city, game: game),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: complete
                      ? null
                      : () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  IslandExplorationScreen(game: game),
                            ),
                          );
                        },
                  icon: const Icon(Icons.gamepad_rounded),
                  label: const Text('JOYSTICK İLE SERBEST GEZ'),
                ),
                const SizedBox(height: 12),
                if (complete)
                  const _CompletionCard()
                else
                  const _MapInstruction(),
                const SizedBox(height: 24),
                const Text(
                  'ROTA GÜNLÜĞÜ',
                  style: TextStyle(
                    color: _orangeDark,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 12),
                ...List.generate(
                  city.stops.length,
                  (index) => _StopTile(
                    stop: city.stops[index],
                    number: index + 1,
                    complete: index < game.completedStops,
                    active: !complete && index == game.completedStops,
                    last: index == city.stops.length - 1,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AdventureMap extends StatelessWidget {
  const _AdventureMap({required this.city, required this.game});
  final City city;
  final GameController game;

  static const _stopPositions = <Alignment>[
    Alignment(-.67, .42),
    Alignment(.02, -.08),
    Alignment(.64, -.53),
  ];

  @override
  Widget build(BuildContext context) {
    final complete = game.isRouteComplete;
    final avatarPosition = game.completedStops == 0
        ? const Alignment(-.86, .78)
        : _stopPositions[game.completedStops - 1];
    final mapName = city.id == 'istanbul'
        ? 'BÜYÜKADA KEŞİF HARİTASI'
        : '${city.name.toUpperCase()} KEŞİF HARİTASI';
    return Container(
      height: 370,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _orange, width: 2.5),
        gradient: const LinearGradient(
          colors: [Color(0xFFAEE0E0), Color(0xFFFFE5A9)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33803A0A),
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(21),
        child: Stack(
          children: [
            const Positioned(
              left: -55,
              top: 58,
              child: _IslandShape(size: 230),
            ),
            const Positioned(
              right: -72,
              bottom: -32,
              child: _IslandShape(size: 270),
            ),
            const Positioned(left: 20, right: 20, top: 16, child: _MapTitle()),
            const Positioned(
              left: 42,
              right: 45,
              top: 159,
              child: RotatedBox(
                quarterTurns: 3,
                child: Divider(color: Color(0xAAFFFFFF), thickness: 3),
              ),
            ),
            const Positioned(
              left: 70,
              right: 30,
              top: 226,
              child: Divider(color: Color(0xAAFFFFFF), thickness: 3),
            ),
            ...List.generate(
              city.stops.length,
              (index) => Align(
                alignment: _stopPositions[index],
                child: _MapStop(
                  stop: city.stops[index],
                  order: index + 1,
                  complete: index < game.completedStops,
                  active: !complete && index == game.completedStops,
                  onTap: !complete && index == game.completedStops
                      ? game.advanceRoute
                      : null,
                ),
              ),
            ),
            AnimatedAlign(
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeInOutBack,
              alignment: avatarPosition,
              child: const _TravelerAvatar(),
            ),
            Positioned(
              right: 12,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xDDFFF9EF),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: _orange),
                ),
                child: Text(
                  complete
                      ? 'ROTA TAMAM'
                      : '$mapName · ${game.completedStops}/${city.stops.length}',
                  style: const TextStyle(
                    color: _orangeDark,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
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

class _MapTitle extends StatelessWidget {
  const _MapTitle();
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: const Color(0xEFFFF9EF),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: _orange),
    ),
    child: const Row(
      children: [
        Icon(Icons.map_rounded, color: _orangeDark, size: 18),
        SizedBox(width: 7),
        Expanded(
          child: Text(
            'GEZGİN HARİTASI',
            style: TextStyle(
              color: _orangeDark,
              fontWeight: FontWeight.w900,
              letterSpacing: .7,
              fontSize: 12,
            ),
          ),
        ),
      ],
    ),
  );
}

class _IslandShape extends StatelessWidget {
  const _IslandShape({required this.size});
  final double size;
  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size * .54,
    decoration: BoxDecoration(
      color: const Color(0xFFBBD279),
      border: Border.all(color: const Color(0xFF719143), width: 3),
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(size),
        topRight: Radius.circular(size * .7),
        bottomLeft: Radius.circular(size * .35),
        bottomRight: Radius.circular(size),
      ),
    ),
  );
}

class _MapStop extends StatelessWidget {
  const _MapStop({
    required this.stop,
    required this.order,
    required this.complete,
    required this.active,
    required this.onTap,
  });
  final RouteStop stop;
  final int order;
  final bool complete;
  final bool active;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: SizedBox(
      width: 94,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: active ? 53 : 45,
            height: active ? 53 : 45,
            decoration: BoxDecoration(
              color: complete
                  ? const Color(0xFF58A66C)
                  : active
                  ? _orange
                  : const Color(0xFFFFFAEF),
              shape: BoxShape.circle,
              border: Border.all(
                color: active ? const Color(0xFFFFDB85) : _orangeDark,
                width: active ? 4 : 2,
              ),
              boxShadow: active
                  ? const [BoxShadow(color: Color(0x889B4D12), blurRadius: 11)]
                  : null,
            ),
            child: Icon(
              complete ? Icons.check_rounded : stop.icon,
              color: complete || active ? Colors.white : _orangeDark,
              size: 23,
            ),
          ),
          const SizedBox(height: 3),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
            decoration: BoxDecoration(
              color: const Color(0xDFFFF9EF),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              '$order. ${stop.name}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: _ink,
                fontWeight: FontWeight.w900,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _TravelerAvatar extends StatelessWidget {
  const _TravelerAvatar();
  @override
  Widget build(BuildContext context) => Stack(
    clipBehavior: Clip.none,
    children: [
      Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFFFFFBF2),
          shape: BoxShape.circle,
          border: Border.all(color: _orangeDark, width: 3),
          boxShadow: const [BoxShadow(color: Color(0x553D220F), blurRadius: 6)],
        ),
        child: const Icon(Icons.hiking_rounded, color: _orange, size: 27),
      ),
      const Positioned(
        bottom: -14,
        left: -16,
        child: SizedBox(
          width: 76,
          child: Text(
            'SEN',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _ink,
              fontWeight: FontWeight.w900,
              fontSize: 10,
            ),
          ),
        ),
      ),
    ],
  );
}

class _MapInstruction extends StatelessWidget {
  const _MapInstruction();
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: const Color(0xFFFFE7BD),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: _orange),
    ),
    child: const Row(
      children: [
        Icon(Icons.touch_app_rounded, color: _orangeDark, size: 28),
        SizedBox(width: 10),
        Expanded(
          child: Text(
            'Haritadaki turuncu hedefe dokun. Gezginin oraya yürüsün ve durağı tamamlasın.',
            style: TextStyle(
              color: _ink,
              height: 1.3,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    ),
  );
}

class _StopTile extends StatelessWidget {
  const _StopTile({
    required this.stop,
    required this.number,
    required this.complete,
    required this.active,
    required this.last,
  });
  final RouteStop stop;
  final int number;
  final bool complete;
  final bool active;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final color = complete || active ? _orange : const Color(0xFFE9C58D);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: Icon(
                complete ? Icons.check_rounded : stop.icon,
                size: 19,
                color: complete || active ? Colors.white : _orangeDark,
              ),
            ),
            if (!last)
              Container(width: 2, height: 45, color: const Color(0xFFE9C58D)),
          ],
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$number. ${stop.name}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: active ? _orangeDark : _ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  stop.note,
                  style: const TextStyle(color: _muted, height: 1.3),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CompletionCard extends StatelessWidget {
  const _CompletionCard();
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: const Color(0xFFFFDF82),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: _orange, width: 2),
    ),
    child: const Row(
      children: [
        Icon(Icons.workspace_premium_rounded, color: _orangeDark, size: 38),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Rota tamamlandı!',
                style: TextStyle(
                  color: _ink,
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Şehir gezgini rozetini kazandın. Yeni bir şehre geçebilirsin.',
                style: TextStyle(color: _ink),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
