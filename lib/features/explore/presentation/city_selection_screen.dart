import 'package:flutter/material.dart';

import '../application/game_controller.dart';
import '../domain/city.dart';
import 'route_journey_screen.dart';

class CitySelectionScreen extends StatelessWidget {
  const CitySelectionScreen({super.key, required this.game});

  final GameController game;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Şehirleri keşfet')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          children: [
            const Text(
              'Bir şehir seç',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            const Text(
              'Her şehirde oyun içi ulaşım adımlarını izleyerek bir rota tamamlayacaksın.',
              style: TextStyle(color: Color(0xFF796C64), height: 1.45),
            ),
            const SizedBox(height: 22),
            ...cities.map(
              (city) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _CityOption(
                  city: city,
                  completed:
                      game.completedRoutes > 0 &&
                      game.selectedCity?.id == city.id &&
                      game.isRouteComplete,
                  onTap: () {
                    game.selectCity(city);
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => RouteJourneyScreen(game: game),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CityOption extends StatelessWidget {
  const _CityOption({
    required this.city,
    required this.completed,
    required this.onTap,
  });

  final City city;
  final bool completed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: city.cardColor,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(city.icon, color: const Color(0xFF2E2522)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      city.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      city.tagline,
                      style: const TextStyle(color: Color(0xFF796C64)),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      completed
                          ? 'Rota tamamlandı · Rozet kazanıldı'
                          : '${city.stops.length} duraklı rota',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_rounded),
            ],
          ),
        ),
      ),
    );
  }
}
