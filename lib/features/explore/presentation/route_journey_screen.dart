import 'package:flutter/material.dart';

import '../application/game_controller.dart';
import '../domain/city.dart';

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
        final currentIndex = game.completedStops.clamp(
          0,
          city.stops.length - 1,
        );
        return Scaffold(
          appBar: AppBar(title: Text(city.name)),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              children: [
                _RouteHero(
                  city: city,
                  progress: game.completedStops / city.stops.length,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Rota durakları',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 14),
                ...List.generate(
                  city.stops.length,
                  (index) => _StopTile(
                    stop: city.stops[index],
                    number: index + 1,
                    complete: index < game.completedStops,
                    active: !complete && index == currentIndex,
                    last: index == city.stops.length - 1,
                  ),
                ),
                const SizedBox(height: 22),
                if (complete)
                  const _CompletionCard()
                else
                  FilledButton.icon(
                    onPressed: () {
                      game.advanceRoute();
                      if (game.isRouteComplete) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Harika! Rotayı tamamladın ve 250 puan kazandın.',
                            ),
                          ),
                        );
                      }
                    },
                    icon: Icon(
                      game.completedStops == 0
                          ? Icons.play_arrow_rounded
                          : Icons.navigation_rounded,
                    ),
                    label: Text(
                      game.completedStops == 0
                          ? 'Rotayı başlat (+50 puan)'
                          : 'Sonraki durağa ilerle (+50 puan)',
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

class _RouteHero extends StatelessWidget {
  const _RouteHero({required this.city, required this.progress});

  final City city;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: city.cardColor,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(city.icon, color: const Color(0xFFC84A31)),
              ),
              const Spacer(),
              Text(
                '${(progress * 100).round()}%',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            city.routeName,
            style: const TextStyle(
              fontSize: 25,
              height: 1.1,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            city.routeDescription,
            style: const TextStyle(color: Color(0xFF5D4E46), height: 1.4),
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              backgroundColor: Colors.white70,
              color: const Color(0xFFC84A31),
            ),
          ),
        ],
      ),
    );
  }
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
    final color = complete || active
        ? const Color(0xFFC84A31)
        : const Color(0xFFE7DAD1);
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
                color: complete || active
                    ? Colors.white
                    : const Color(0xFF796C64),
              ),
            ),
            if (!last)
              Container(width: 2, height: 45, color: const Color(0xFFE7DAD1)),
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
                    color: active ? const Color(0xFFC84A31) : null,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  stop.note,
                  style: const TextStyle(color: Color(0xFF796C64), height: 1.3),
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
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE5B1),
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.workspace_premium_rounded,
            color: Color(0xFFC84A31),
            size: 38,
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rota tamamlandı!',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 3),
                Text('Şehir gezgini rozetini kazandın.'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
