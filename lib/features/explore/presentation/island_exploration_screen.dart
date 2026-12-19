import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart' hide Color;

import '../application/game_controller.dart';
import '../domain/city.dart';

class IslandExplorationScreen extends StatefulWidget {
  const IslandExplorationScreen({super.key, required this.game});

  final GameController game;

  @override
  State<IslandExplorationScreen> createState() =>
      _IslandExplorationScreenState();
}

class _IslandExplorationScreenState extends State<IslandExplorationScreen> {
  late final IslandExplorerGame _islandGame;

  @override
  void initState() {
    super.initState();
    _islandGame = IslandExplorerGame(gameController: widget.game);
  }

  @override
  void dispose() {
    _islandGame.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final city = widget.game.selectedCity!;
    return AnimatedBuilder(
      animation: widget.game,
      builder: (context, _) => Scaffold(
        backgroundColor: const Color(0xFFFFF5E5),
        appBar: AppBar(title: Text('${city.name} · Serbest keşif')),
        body: Column(
          children: [
            _GameHud(city: city, game: widget.game),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: GameWidget(game: _islandGame),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Text(
                'Sol alttaki joysticki sürükle. Turuncu hedefe yaklaşınca durak otomatik tamamlanır.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF855D40),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GameHud extends StatelessWidget {
  const _GameHud({required this.city, required this.game});
  final City city;
  final GameController game;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    margin: const EdgeInsets.fromLTRB(12, 10, 12, 12),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
    decoration: BoxDecoration(
      color: const Color(0xFFFFE7BD),
      border: Border.all(color: const Color(0xFFE87920), width: 2),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: [
        const Icon(Icons.hiking_rounded, color: Color(0xFFE87920)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            '${city.routeName} · ${game.completedStops}/${city.stops.length}',
            style: const TextStyle(
              color: Color(0xFF3D220F),
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        const Icon(Icons.monetization_on_rounded, color: Color(0xFFE87920)),
        const SizedBox(width: 4),
        Text(
          '${game.points}',
          style: const TextStyle(
            color: Color(0xFF3D220F),
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    ),
  );
}

class IslandExplorerGame extends FlameGame {
  IslandExplorerGame({required this.gameController});

  final GameController gameController;
  final List<Vector2> _stopPositions = <Vector2>[];
  final List<CircleComponent> _stopMarkers = <CircleComponent>[];
  late final CircleComponent _traveler;
  late final JoystickComponent _joystick;

  @override
  Color backgroundColor() => const Color(0xFFAEE0E0);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(
      RectangleComponent(
        size: size,
        paint: Paint()..color = const Color(0xFFAEE0E0),
      ),
    );
    _drawIslands();

    _stopPositions.addAll([
      Vector2(size.x * .28, size.y * .72),
      Vector2(size.x * .60, size.y * .48),
      Vector2(size.x * .76, size.y * .20),
    ]);

    for (var index = 0; index < _stopPositions.length; index++) {
      final marker = CircleComponent(
        radius: 27,
        position: _stopPositions[index],
        anchor: Anchor.center,
        paint: Paint()
          ..color = index < gameController.completedStops
              ? const Color(0xFF58A66C)
              : const Color(0xFFE87920),
      );
      marker.add(
        TextComponent(
          text: '${index + 1}',
          anchor: Anchor.center,
          position: marker.size / 2,
          textRenderer: TextPaint(
            style: const TextStyle(
              color: Color(0xFFFFFFFF),
              fontWeight: FontWeight.w900,
              fontSize: 17,
            ),
          ),
        ),
      );
      _stopMarkers.add(marker);
      add(marker);
      add(_label(_stopLabel(index), _stopPositions[index] + Vector2(-38, 37)));
    }

    _traveler = CircleComponent(
      radius: 20,
      position: Vector2(size.x * .14, size.y * .84),
      anchor: Anchor.center,
      paint: Paint()..color = const Color(0xFFFFF9ED),
    );
    _traveler.add(
      CircleComponent(
        radius: 16,
        position: Vector2.all(20),
        anchor: Anchor.center,
        paint: Paint()..color = const Color(0xFF9E4112),
      ),
    );
    _traveler.add(
      TextComponent(
        text: 'SEN',
        position: Vector2(-13, 46),
        textRenderer: TextPaint(
          style: const TextStyle(
            color: Color(0xFF3D220F),
            fontWeight: FontWeight.w900,
            fontSize: 10,
          ),
        ),
      ),
    );
    add(_traveler);

    _joystick = JoystickComponent(
      size: 116,
      margin: const EdgeInsets.only(left: 24, bottom: 24),
      background: CircleComponent(
        radius: 58,
        paint: Paint()..color = const Color(0x88FFF7E2),
      ),
      knob: CircleComponent(
        radius: 27,
        paint: Paint()..color = const Color(0xFFE87920),
      ),
    );
    add(_joystick);
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!_traveler.isMounted) return;

    final movement = _joystick.relativeDelta * 150 * dt;
    _traveler.position += movement;
    _traveler.position.x = _traveler.position.x
        .clamp(22, size.x - 22)
        .toDouble();
    _traveler.position.y = _traveler.position.y
        .clamp(22, size.y - 22)
        .toDouble();

    if (gameController.isRouteComplete ||
        gameController.completedStops >= _stopPositions.length) {
      return;
    }
    final activeIndex = gameController.completedStops;
    if (_traveler.position.distanceTo(_stopPositions[activeIndex]) < 38) {
      _stopMarkers[activeIndex].paint.color = const Color(0xFF58A66C);
      gameController.advanceRoute();
    }
  }

  void _drawIslands() {
    add(
      CircleComponent(
        radius: size.x * .32,
        position: Vector2(size.x * .27, size.y * .56),
        anchor: Anchor.center,
        paint: Paint()..color = const Color(0xFFBBD279),
      ),
    );
    add(
      CircleComponent(
        radius: size.x * .39,
        position: Vector2(size.x * .78, size.y * .35),
        anchor: Anchor.center,
        paint: Paint()..color = const Color(0xFFBBD279),
      ),
    );
    add(
      RectangleComponent(
        size: Vector2(size.x * .46, 18),
        position: Vector2(size.x * .36, size.y * .56),
        angle: -.68,
        paint: Paint()..color = const Color(0xFFF6CC7C),
      ),
    );
    add(
      RectangleComponent(
        size: Vector2(size.x * .33, 14),
        position: Vector2(size.x * .51, size.y * .38),
        angle: -.8,
        paint: Paint()..color = const Color(0xFFF6CC7C),
      ),
    );
    add(_label('BÜYÜKADA', Vector2(size.x * .56, size.y * .72)));
  }

  String _stopLabel(int index) => switch (index) {
    0 => 'Karaköy',
    1 => 'Kabataş',
    _ => 'Büyükada',
  };

  TextComponent _label(String text, Vector2 position) => TextComponent(
    text: text,
    position: position,
    textRenderer: TextPaint(
      style: const TextStyle(
        color: Color(0xFF3D220F),
        fontWeight: FontWeight.w900,
        fontSize: 11,
      ),
    ),
  );
}
