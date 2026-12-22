import 'dart:math';

import 'entities/city_level.dart';
import 'entities/defense_tower.dart';
import 'entities/enemy.dart';
import 'entities/game_state.dart';

/// Kule savunma kurallarını Flutter'dan bağımsız çalıştıran saf Dart motoru.
class GameEngine {
  GameEngine({CityLevel level = istanbulLevel, int initialTravelPoints = 180})
    : _state = GameState(
        level: level,
        monumentHealth: level.monument.maxHealth,
        travelPoints: initialTravelPoints,
        wave: 0,
        isWaveActive: false,
        towers: const [],
        enemies: const [],
      );

  GameState _state;
  int _towerSequence = 0;
  int _enemySequence = 0;
  GameState get state => _state;

  bool placeTower(TowerType type, double position) {
    final blueprint = towerBlueprints[type]!;
    if (_state.isDefeated ||
        position < 8 ||
        position > _state.level.pathLength - 8) {
      return false;
    }
    if (_state.travelPoints < blueprint.cost) {
      return false;
    }
    if (_state.towers.any((tower) => (tower.position - position).abs() < 7)) {
      return false;
    }
    _towerSequence++;
    _state = _state.copyWith(
      travelPoints: _state.travelPoints - blueprint.cost,
      towers: [
        ..._state.towers,
        DefenseTower(
          id: 'tower-$_towerSequence',
          type: type,
          position: position,
        ),
      ],
      message: '${blueprint.name} savunma hattına yerleştirildi.',
    );
    return true;
  }

  bool startNextWave() {
    if (_state.isWaveActive || _state.isDefeated) return false;
    final nextWave = _state.wave + 1;
    final spawned = List<Enemy>.generate(3 + nextWave, (index) {
      _enemySequence++;
      final type = EnemyType.values[index % EnemyType.values.length];
      return Enemy(
        id: 'enemy-$_enemySequence',
        type: type,
        health: 36 + nextWave * 9.0,
        maxHealth: 36 + nextWave * 9.0,
        speed: .85 + nextWave * .08,
        position: -index * 9.0,
        reward: 12 + nextWave * 2,
      );
    });
    _state = _state.copyWith(
      wave: nextWave,
      isWaveActive: true,
      enemies: spawned,
      message: '$nextWave. dalga başladı: ${spawned.length} tehdit yaklaşıyor.',
    );
    return true;
  }

  /// [seconds] kadar zaman ilerletir; hedef bulma, yavaşlatma, hasar ve ekonomi burada hesaplanır.
  GameState tick(double seconds) {
    if (!_state.isWaveActive || seconds <= 0 || _state.isDefeated) {
      return _state;
    }
    final originalEnemies = _state.enemies;
    final slowed = <String>{};
    for (final tower in _state.towers.where(
      (tower) => tower.type == TowerType.nazarBoncugu,
    )) {
      for (final enemy in originalEnemies.where(
        (enemy) =>
            (enemy.position - tower.position).abs() <= tower.blueprint.range,
      )) {
        slowed.add(enemy.id);
      }
    }
    final damaged = <String, double>{};
    for (final tower in _state.towers.where(
      (tower) =>
          tower.type != TowerType.nazarBoncugu &&
          tower.type != TowerType.mehter,
    )) {
      final targets = originalEnemies
          .where(
            (enemy) =>
                (enemy.position - tower.position).abs() <=
                tower.blueprint.range,
          )
          .toList();
      if (targets.isEmpty) continue;
      final buff = _isBuffed(tower)
          ? towerBlueprints[TowerType.mehter]!.buffMultiplier
          : 1.0;
      final damage =
          tower.blueprint.damagePerSecond *
          tower.upgradeMultiplier *
          buff *
          seconds;
      if (tower.type == TowerType.semaver || tower.type == TowerType.sahiTopu) {
        final focus = targets.first;
        for (final enemy in targets.where(
          (enemy) =>
              (enemy.position - focus.position).abs() <=
              tower.blueprint.areaRadius,
        )) {
          damaged[enemy.id] = (damaged[enemy.id] ?? 0) + damage;
        }
      } else {
        final target = targets.reduce(
          (a, b) => a.position > b.position ? a : b,
        );
        damaged[target.id] = (damaged[target.id] ?? 0) + damage;
      }
    }
    var points = _state.travelPoints;
    var health = _state.monumentHealth;
    final nextEnemies = <Enemy>[];
    for (final enemy in originalEnemies) {
      final afterHit = enemy.copyWith(
        health: enemy.health - (damaged[enemy.id] ?? 0),
      );
      if (afterHit.isDefeated) {
        points += enemy.reward;
        continue;
      }
      final speed =
          enemy.speed *
          (slowed.contains(enemy.id)
              ? towerBlueprints[TowerType.nazarBoncugu]!.slowMultiplier
              : 1);
      final moved = afterHit.copyWith(
        position: afterHit.position + speed * seconds,
      );
      if (moved.position >= _state.level.pathLength) {
        health = max(0, health - 14);
      } else {
        nextEnemies.add(moved);
      }
    }
    final active = nextEnemies.isNotEmpty && health > 0;
    _state = _state.copyWith(
      monumentHealth: health,
      travelPoints: points,
      enemies: nextEnemies,
      isWaveActive: active,
      message: health == 0
          ? '${_state.level.monument.name} zarar gördü. Bölümü yeniden dene.'
          : active
          ? 'Savunma sürüyor.'
          : 'Dalga püskürtüldü! Seyahat Puanı kazandın.',
    );
    return _state;
  }

  bool _isBuffed(DefenseTower tower) => _state.towers.any(
    (other) =>
        other.type == TowerType.mehter &&
        (other.position - tower.position).abs() <= other.blueprint.range,
  );
}
