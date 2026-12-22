enum EnemyType { eserHirsizi, betonlasmaGolemi, kacakKazici }

class Enemy {
  const Enemy({
    required this.id,
    required this.type,
    required this.health,
    required this.maxHealth,
    required this.speed,
    required this.position,
    required this.reward,
  });

  final String id;
  final EnemyType type;
  final double health;
  final double maxHealth;
  final double speed;
  final double position;
  final int reward;

  bool get isDefeated => health <= 0;
  Enemy copyWith({double? health, double? position}) => Enemy(
    id: id,
    type: type,
    health: health ?? this.health,
    maxHealth: maxHealth,
    speed: speed,
    position: position ?? this.position,
    reward: reward,
  );
}
