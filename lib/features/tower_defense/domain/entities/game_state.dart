import 'city_level.dart';
import 'defense_tower.dart';
import 'enemy.dart';

class GameState {
  const GameState({
    required this.level,
    required this.monumentHealth,
    required this.travelPoints,
    required this.wave,
    required this.isWaveActive,
    required this.towers,
    required this.enemies,
    this.message = 'Kulelerini seç ve dalgayı başlat.',
  });

  final CityLevel level;
  final int monumentHealth;
  final int travelPoints;
  final int wave;
  final bool isWaveActive;
  final List<DefenseTower> towers;
  final List<Enemy> enemies;
  final String message;

  bool get isDefeated => monumentHealth <= 0;
  bool get isCitySaved =>
      !isWaveActive && wave > 0 && enemies.isEmpty && !isDefeated;
  GameState copyWith({
    int? monumentHealth,
    int? travelPoints,
    int? wave,
    bool? isWaveActive,
    List<DefenseTower>? towers,
    List<Enemy>? enemies,
    String? message,
  }) => GameState(
    level: level,
    monumentHealth: monumentHealth ?? this.monumentHealth,
    travelPoints: travelPoints ?? this.travelPoints,
    wave: wave ?? this.wave,
    isWaveActive: isWaveActive ?? this.isWaveActive,
    towers: towers ?? this.towers,
    enemies: enemies ?? this.enemies,
    message: message ?? this.message,
  );
}
