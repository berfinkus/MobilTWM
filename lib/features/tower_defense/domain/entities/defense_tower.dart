/// Savunma birimlerinin UI'dan bağımsız oyun verisi.
enum TowerType { nazarBoncugu, semaver, mehter, yeniceriOkcusu, sahiTopu }

class TowerBlueprint {
  const TowerBlueprint({
    required this.type,
    required this.name,
    required this.cost,
    required this.range,
    required this.damagePerSecond,
    required this.slowMultiplier,
    required this.areaRadius,
    required this.buffMultiplier,
  });

  final TowerType type;
  final String name;
  final int cost;
  final double range;
  final double damagePerSecond;
  final double slowMultiplier;
  final double areaRadius;
  final double buffMultiplier;
}

const towerBlueprints = <TowerType, TowerBlueprint>{
  TowerType.nazarBoncugu: TowerBlueprint(
    type: TowerType.nazarBoncugu,
    name: 'Nazar Boncuğu',
    cost: 40,
    range: 19,
    damagePerSecond: 0,
    slowMultiplier: .52,
    areaRadius: 0,
    buffMultiplier: 1,
  ),
  TowerType.semaver: TowerBlueprint(
    type: TowerType.semaver,
    name: 'Semaver',
    cost: 65,
    range: 16,
    damagePerSecond: 17,
    slowMultiplier: 1,
    areaRadius: 9,
    buffMultiplier: 1,
  ),
  TowerType.mehter: TowerBlueprint(
    type: TowerType.mehter,
    name: 'Mehter Takımı',
    cost: 55,
    range: 17,
    damagePerSecond: 0,
    slowMultiplier: 1,
    areaRadius: 0,
    buffMultiplier: 1.35,
  ),
  TowerType.yeniceriOkcusu: TowerBlueprint(
    type: TowerType.yeniceriOkcusu,
    name: 'Yeniçeri Okçusu',
    cost: 75,
    range: 30,
    damagePerSecond: 28,
    slowMultiplier: 1,
    areaRadius: 0,
    buffMultiplier: 1,
  ),
  TowerType.sahiTopu: TowerBlueprint(
    type: TowerType.sahiTopu,
    name: 'Şahi Topu',
    cost: 115,
    range: 24,
    damagePerSecond: 46,
    slowMultiplier: 1,
    areaRadius: 13,
    buffMultiplier: 1,
  ),
};

class DefenseTower {
  const DefenseTower({
    required this.id,
    required this.type,
    required this.position,
    this.level = 1,
  });

  final String id;
  final TowerType type;
  final double position;
  final int level;

  TowerBlueprint get blueprint => towerBlueprints[type]!;
  double get upgradeMultiplier => 1 + (level - 1) * .35;
  DefenseTower upgrade() =>
      DefenseTower(id: id, type: type, position: position, level: level + 1);
}
