import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/entities/city_level.dart';
import '../domain/entities/defense_tower.dart';
import '../domain/entities/enemy.dart';
import '../domain/entities/game_state.dart';
import 'game_cubit.dart';

class TowerDefenseGameScreen extends StatelessWidget {
  const TowerDefenseGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GameCubit(),
      child: const _TowerDefenseView(),
    );
  }
}

class _TowerDefenseView extends StatefulWidget {
  const _TowerDefenseView();

  @override
  State<_TowerDefenseView> createState() => _TowerDefenseViewState();
}

class _TowerDefenseViewState extends State<_TowerDefenseView> {
  TowerType _selectedTower = TowerType.nazarBoncugu;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<GameCubit, GameState>(
          builder: (context, state) {
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
              children: [
                _Header(level: state.level, points: state.travelPoints),
                const SizedBox(height: 16),
                _MonumentCard(state: state),
                const SizedBox(height: 14),
                _Battlefield(
                  state: state,
                  selectedTower: _selectedTower,
                  onPlace: (position) {
                    context.read<GameCubit>().placeTower(
                      _selectedTower,
                      position,
                    );
                  },
                ),
                const SizedBox(height: 12),
                Text(
                  state.message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF624A38),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                _TowerShop(
                  selected: _selectedTower,
                  onChanged: (type) => setState(() => _selectedTower = type),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: state.isWaveActive || state.isDefeated
                      ? null
                      : () => context.read<GameCubit>().startWave(),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(
                    state.wave == 0
                        ? '1. DALGAYI BAŞLAT'
                        : '${state.wave + 1}. DALGAYI BAŞLAT',
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFC83E3B),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => _chooseLevel(context),
                  icon: const Icon(Icons.map_rounded),
                  label: const Text('TÜRKİYE HARİTASINA DÖN'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _chooseLevel(BuildContext context) async {
    final chosen = await showModalBottomSheet<CityLevel>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => ListView(
        shrinkWrap: true,
        children: [
          const ListTile(
            title: Text('Şehir seç'),
            subtitle: Text('Her şehirde farklı bir ana yapıyı koru.'),
          ),
          ...playableLevels.map(
            (level) => ListTile(
              leading: const Icon(
                Icons.location_on_rounded,
                color: Color(0xFF008B9B),
              ),
              title: Text('${level.chapter}. ${level.cityName}'),
              subtitle: Text(level.monument.name),
              onTap: () => Navigator.pop(sheetContext, level),
            ),
          ),
        ],
      ),
    );
    if (chosen != null && context.mounted) {
      context.read<GameCubit>().selectLevel(chosen);
    }
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.level, required this.points});

  final CityLevel level;
  final int points;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.explore_rounded, color: Color(0xFF008B9B), size: 31),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'TWM',
                style: TextStyle(
                  color: Color(0xFF3D2B1F),
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                '${level.chapter}. Bölüm · ${level.cityName}',
                style: const TextStyle(
                  color: Color(0xFF735C48),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        _PointBadge(points: points),
      ],
    );
  }
}

class _PointBadge extends StatelessWidget {
  const _PointBadge({required this.points});

  final int points;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: _panelDecoration(const Color(0xFFF5B700)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.stars_rounded, size: 18, color: Color(0xFF3D2B1F)),
          const SizedBox(width: 5),
          Text(
            '$points SP',
            style: const TextStyle(
              color: Color(0xFF3D2B1F),
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _MonumentCard extends StatelessWidget {
  const _MonumentCard({required this.state});

  final GameState state;

  @override
  Widget build(BuildContext context) {
    final health = state.monumentHealth / state.level.monument.maxHealth;
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: _panelDecoration(Colors.white),
      child: Row(
        children: [
          const Icon(
            Icons.account_balance_rounded,
            size: 39,
            color: Color(0xFF008B9B),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  state.level.monument.name,
                  style: const TextStyle(
                    color: Color(0xFF3D2B1F),
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 7),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: LinearProgressIndicator(
                    value: health,
                    minHeight: 11,
                    backgroundColor: const Color(0xFFF5D8D0),
                    color: const Color(0xFFC83E3B),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Ana yapı canı: ${state.monumentHealth}',
                  style: const TextStyle(
                    color: Color(0xFF735C48),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Battlefield extends StatelessWidget {
  const _Battlefield({
    required this.state,
    required this.selectedTower,
    required this.onPlace,
  });

  final GameState state;
  final TowerType selectedTower;
  final ValueChanged<double> onPlace;

  @override
  Widget build(BuildContext context) {
    const spots = [18.0, 39.0, 60.0, 81.0];
    return Container(
      height: 235,
      decoration: _panelDecoration(const Color(0xFFE8D4A8)),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          double xFor(double position) =>
              (position.clamp(0, 100) / 100) * (width - 34) + 5;
          return Stack(
            children: [
              const Positioned(
                left: 18,
                top: 20,
                child: Text(
                  'İLERLEYEN YOL',
                  style: TextStyle(
                    color: Color(0xFF725334),
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
              ),
              Positioned(
                left: 18,
                right: 18,
                top: 112,
                child: Container(
                  height: 42,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCEB17E),
                    border: Border.all(
                      color: const Color(0xFF3D2B1F),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
              for (final spot in spots)
                Positioned(
                  left: xFor(spot) - 25,
                  bottom: 15,
                  child: _BuildSpot(
                    active: state.towers.any(
                      (tower) => (tower.position - spot).abs() < 1,
                    ),
                    selected: selectedTower,
                    onTap: () => onPlace(spot),
                  ),
                ),
              for (final tower in state.towers)
                Positioned(
                  left: xFor(tower.position) - 19,
                  top: 145,
                  child: _TowerToken(type: tower.type, level: tower.level),
                ),
              for (final enemy in state.enemies.where(
                (enemy) => enemy.position >= 0,
              ))
                Positioned(
                  left: xFor(enemy.position) - 16,
                  top: 86,
                  child: _EnemyToken(enemy: enemy),
                ),
              const Positioned(
                right: 14,
                top: 70,
                child: Icon(
                  Icons.account_balance_rounded,
                  color: Color(0xFF008B9B),
                  size: 48,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _BuildSpot extends StatelessWidget {
  const _BuildSpot({
    required this.active,
    required this.selected,
    required this.onTap,
  });

  final bool active;
  final TowerType selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: active ? null : onTap,
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: active ? Colors.transparent : const Color(0x99FFF9E9),
          shape: BoxShape.circle,
          border: Border.all(
            color: active ? Colors.transparent : const Color(0xFF3D2B1F),
            width: 2,
          ),
        ),
        child: active
            ? null
            : Icon(
                _towerIcon(selected),
                color: const Color(0xFF3D2B1F),
                size: 20,
              ),
      ),
    );
  }
}

class _TowerToken extends StatelessWidget {
  const _TowerToken({required this.type, required this.level});

  final TowerType type;
  final int level;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: _towerColor(type),
            border: Border.all(color: const Color(0xFF3D2B1F), width: 2),
            shape: BoxShape.circle,
          ),
          child: Icon(_towerIcon(type), color: Colors.white, size: 20),
        ),
        Text(
          '★' * level,
          style: const TextStyle(color: Color(0xFFF5B700), fontSize: 10),
        ),
      ],
    );
  }
}

class _EnemyToken extends StatelessWidget {
  const _EnemyToken({required this.enemy});

  final Enemy enemy;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(_enemyIcon(enemy.type), color: const Color(0xFF3D2B1F), size: 29),
        SizedBox(
          width: 26,
          child: LinearProgressIndicator(
            value: enemy.health / enemy.maxHealth,
            minHeight: 4,
            color: const Color(0xFFC83E3B),
            backgroundColor: Colors.white,
          ),
        ),
      ],
    );
  }
}

class _TowerShop extends StatelessWidget {
  const _TowerShop({required this.selected, required this.onChanged});

  final TowerType selected;
  final ValueChanged<TowerType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'SAVUNMA BİRİMLERİ',
          style: TextStyle(
            color: Color(0xFF3D2B1F),
            fontWeight: FontWeight.w900,
            letterSpacing: .8,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 96,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: TowerType.values.length,
            separatorBuilder: (_, _) => const SizedBox(width: 9),
            itemBuilder: (context, index) {
              final type = TowerType.values[index];
              final item = towerBlueprints[type]!;
              final selectedItem = type == selected;
              return GestureDetector(
                onTap: () => onChanged(type),
                child: Container(
                  width: 116,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: selectedItem
                        ? const Color(0xFF008B9B)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: const Color(0xFF3D2B1F),
                      width: 2,
                    ),
                    boxShadow: const [
                      BoxShadow(color: Color(0x553D2B1F), offset: Offset(0, 3)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        _towerIcon(type),
                        color: selectedItem ? Colors.white : _towerColor(type),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: selectedItem
                              ? Colors.white
                              : const Color(0xFF3D2B1F),
                          fontWeight: FontWeight.w900,
                          fontSize: 11,
                        ),
                      ),
                      Text(
                        '${item.cost} SP',
                        style: TextStyle(
                          color: selectedItem
                              ? const Color(0xFFFFE29A)
                              : const Color(0xFF8A5A20),
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

BoxDecoration _panelDecoration(Color color) {
  return BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(18),
    border: Border.all(color: const Color(0xFF3D2B1F), width: 2.5),
    boxShadow: const [
      BoxShadow(color: Color(0x663D2B1F), offset: Offset(0, 4)),
    ],
  );
}

IconData _towerIcon(TowerType type) => switch (type) {
  TowerType.nazarBoncugu => Icons.visibility_rounded,
  TowerType.semaver => Icons.coffee_rounded,
  TowerType.mehter => Icons.music_note_rounded,
  TowerType.yeniceriOkcusu => Icons.architecture_rounded,
  TowerType.sahiTopu => Icons.gps_fixed_rounded,
};

Color _towerColor(TowerType type) => switch (type) {
  TowerType.nazarBoncugu => const Color(0xFF008B9B),
  TowerType.semaver => const Color(0xFFD97724),
  TowerType.mehter => const Color(0xFFC83E3B),
  TowerType.yeniceriOkcusu => const Color(0xFF4E7D77),
  TowerType.sahiTopu => const Color(0xFF5B4636),
};

IconData _enemyIcon(EnemyType type) => switch (type) {
  EnemyType.eserHirsizi => Icons.person_search_rounded,
  EnemyType.betonlasmaGolemi => Icons.apartment_rounded,
  EnemyType.kacakKazici => Icons.construction_rounded,
};
