import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/entities/city_level.dart';
import '../domain/entities/defense_tower.dart';
import '../domain/entities/enemy.dart';
import '../domain/entities/game_state.dart';
import 'game_cubit.dart';

/// Kart destesi ve arena düzeniyle TWM'nin ilk savaş ekranı.
class TowerDefenseGameScreen extends StatelessWidget {
  const TowerDefenseGameScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocProvider(create: (_) => GameCubit(), child: const _GameView());
}

class _GameView extends StatefulWidget {
  const _GameView();

  @override
  State<_GameView> createState() => _GameViewState();
}

class _GameViewState extends State<_GameView> {
  TowerType _selectedTower = TowerType.nazarBoncugu;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFF1D3157),
    body: SafeArea(
      child: BlocBuilder<GameCubit, GameState>(
        builder: (context, state) => Column(
          children: [
            _TopHud(level: state.level, points: state.travelPoints),
            Expanded(
              child: _Arena(
                state: state,
                selectedTower: _selectedTower,
                onPlace: (position) => context.read<GameCubit>().placeTower(
                  _selectedTower,
                  position,
                ),
              ),
            ),
            _BattleMessage(message: state.message),
            _CardDeck(
              selected: _selectedTower,
              points: state.travelPoints,
              onChanged: (tower) => setState(() => _selectedTower = tower),
            ),
            _BattleControls(
              state: state,
              onStart: context.read<GameCubit>().startWave,
              onMap: () => _chooseLevel(context),
            ),
          ],
        ),
      ),
    ),
  );

  Future<void> _chooseLevel(BuildContext context) async {
    final chosen = await showModalBottomSheet<CityLevel>(
      context: context,
      backgroundColor: const Color(0xFFF4E4C1),
      showDragHandle: true,
      builder: (sheetContext) => ListView(
        shrinkWrap: true,
        children: [
          const ListTile(
            title: Text(
              'TÜRKİYE HARİTASI',
              style: TextStyle(fontWeight: FontWeight.w900),
            ),
            subtitle: Text('Koruyacağın şehri ve tarihi yapıyı seç.'),
          ),
          ...playableLevels.map(
            (level) => ListTile(
              leading: _RoundIcon(
                icon: Icons.location_on_rounded,
                color: _cityColor(level),
              ),
              title: Text('${level.chapter}. ${level.cityName}'),
              subtitle: Text(level.monument.name),
              trailing: const Icon(Icons.play_arrow_rounded),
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

class _TopHud extends StatelessWidget {
  const _TopHud({required this.level, required this.points});
  final CityLevel level;
  final int points;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
    decoration: const BoxDecoration(
      gradient: LinearGradient(colors: [Color(0xFF263F75), Color(0xFF15294E)]),
      border: Border(bottom: BorderSide(color: Color(0xFFF5B700), width: 2)),
    ),
    child: Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFF008B9B),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFF4E4C1), width: 2),
          ),
          child: const Icon(Icons.explore_rounded, color: Colors.white),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'TWM SAVAŞ HARİTASI',
                style: TextStyle(
                  color: Color(0xFFFFEBC9),
                  fontWeight: FontWeight.w900,
                  fontSize: 12,
                  letterSpacing: .7,
                ),
              ),
              Text(
                '${level.chapter}. Bölüm · ${level.cityName}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFDA54), Color(0xFFF09B12)],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF3D2B1F), width: 2),
            boxShadow: const [
              BoxShadow(color: Color(0xCC071329), offset: Offset(0, 3)),
            ],
          ),
          child: Row(
            children: [
              const Icon(
                Icons.stars_rounded,
                color: Color(0xFF3D2B1F),
                size: 18,
              ),
              const SizedBox(width: 4),
              Text(
                '$points',
                style: const TextStyle(
                  color: Color(0xFF3D2B1F),
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _Arena extends StatelessWidget {
  const _Arena({
    required this.state,
    required this.selectedTower,
    required this.onPlace,
  });
  final GameState state;
  final TowerType selectedTower;
  final ValueChanged<double> onPlace;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.fromLTRB(10, 10, 10, 0),
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: const Color(0xFF0F1F38), width: 3),
      boxShadow: const [
        BoxShadow(
          color: Color(0x99000000),
          blurRadius: 8,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        double xFor(double value) =>
            (value.clamp(0, 100) / 100) * (width - 44) + 9;
        const spots = [18.0, 39.0, 60.0, 81.0];
        return Stack(
          children: [
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF77C86C), Color(0xFF349B67)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
            const Positioned(left: 0, right: 0, top: 126, child: _River()),
            const Positioned(left: 0, right: 0, top: 194, child: _River()),
            Positioned(left: width / 2 - 37, top: 110, child: const _Bridge()),
            Positioned(left: width / 2 - 37, top: 178, child: const _Bridge()),
            const Positioned(
              left: 10,
              top: 16,
              child: _Base(
                icon: Icons.dangerous_rounded,
                label: 'İSTİLACI KAMPI',
                color: Color(0xFFC83E3B),
              ),
            ),
            Positioned(
              right: 10,
              bottom: 17,
              child: _Base(
                icon: Icons.account_balance_rounded,
                label: state.level.monument.name,
                color: const Color(0xFF008B9B),
                showKizKulesi: state.level.monument.id == 'kiz-kulesi',
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 80,
              child: _HealthStrip(state: state),
            ),
            for (final spot in spots)
              Positioned(
                left: xFor(spot) - 25,
                bottom: 105,
                child: _BuildSpot(
                  active: state.towers.any(
                    (tower) => (tower.position - spot).abs() < 1,
                  ),
                  type: selectedTower,
                  onTap: () => onPlace(spot),
                ),
              ),
            for (final tower in state.towers)
              Positioned(
                left: xFor(tower.position) - 22,
                bottom: 102,
                child: _TowerPawn(type: tower.type, level: tower.level),
              ),
            for (final enemy in state.enemies.where(
              (enemy) => enemy.position >= 0,
            ))
              Positioned(
                left: xFor(enemy.position) - 18,
                top: enemy.position < 52 ? 87 : 154,
                child: _EnemyPawn(enemy: enemy),
              ),
            const Positioned(left: 14, bottom: 14, child: _ArenaTip()),
          ],
        );
      },
    ),
  );
}

class _River extends StatelessWidget {
  const _River();
  @override
  Widget build(BuildContext context) => Container(
    height: 54,
    color: const Color(0xFF2A9FE0),
    child: const Center(
      child: Text(
        '≈  ≈  ≈  ≈  ≈  ≈',
        style: TextStyle(
          color: Color(0x99D9F7FF),
          fontWeight: FontWeight.w900,
          fontSize: 16,
        ),
      ),
    ),
  );
}

class _Bridge extends StatelessWidget {
  const _Bridge();
  @override
  Widget build(BuildContext context) => Container(
    width: 74,
    height: 34,
    decoration: BoxDecoration(
      color: const Color(0xFFC9934F),
      border: Border.all(color: const Color(0xFF55351D), width: 2),
      borderRadius: BorderRadius.circular(7),
    ),
    alignment: Alignment.center,
    child: const Icon(
      Icons.horizontal_rule_rounded,
      color: Color(0xFFF8D487),
      size: 30,
    ),
  );
}

class _Base extends StatelessWidget {
  const _Base({
    required this.icon,
    required this.label,
    required this.color,
    this.showKizKulesi = false,
  });
  final IconData icon;
  final String label;
  final Color color;
  final bool showKizKulesi;
  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      SizedBox(
        width: showKizKulesi ? 82 : 52,
        height: showKizKulesi ? 82 : 52,
        child: showKizKulesi
            ? Image.asset(
                'assets/images/kiz_kulesi_3d.png',
                fit: BoxFit.contain,
              )
            : Container(
                decoration: BoxDecoration(
                  color: color,
                  border: Border.all(color: const Color(0xFF17233C), width: 3),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: const [
                    BoxShadow(color: Color(0x66000000), offset: Offset(0, 3)),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 30),
              ),
      ),
      const SizedBox(height: 3),
      SizedBox(
        width: 90,
        child: Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Color(0xFF173136),
            fontWeight: FontWeight.w900,
            fontSize: 9,
          ),
        ),
      ),
    ],
  );
}

class _HealthStrip extends StatelessWidget {
  const _HealthStrip({required this.state});
  final GameState state;
  @override
  Widget build(BuildContext context) {
    final health = state.monumentHealth / state.level.monument.maxHealth;
    return Container(
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: const Color(0xDD10243D),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFDAE8FF)),
      ),
      child: Row(
        children: [
          const Icon(Icons.shield_rounded, color: Color(0xFF73C8FF), size: 16),
          const SizedBox(width: 6),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(9),
              child: LinearProgressIndicator(
                value: health,
                minHeight: 9,
                backgroundColor: const Color(0xFF59303A),
                color: const Color(0xFF39D084),
              ),
            ),
          ),
          const SizedBox(width: 7),
          Text(
            '${state.monumentHealth}',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _BuildSpot extends StatelessWidget {
  const _BuildSpot({
    required this.active,
    required this.type,
    required this.onTap,
  });
  final bool active;
  final TowerType type;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: active ? null : onTap,
    child: Container(
      width: 53,
      height: 53,
      decoration: BoxDecoration(
        color: active ? Colors.transparent : const Color(0xCCFFF2C8),
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF5A351E), width: 3),
        boxShadow: const [
          BoxShadow(color: Color(0x55000000), offset: Offset(0, 3)),
        ],
      ),
      child: active
          ? null
          : Icon(_towerIcon(type), color: _towerColor(type), size: 25),
    ),
  );
}

class _TowerPawn extends StatelessWidget {
  const _TowerPawn({required this.type, required this.level});
  final TowerType type;
  final int level;
  @override
  Widget build(BuildContext context) {
    final assetPath = _towerAsset(type);
    if (assetPath != null) {
      return SizedBox(
        width: 60,
        height: 72,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Positioned.fill(child: Image.asset(assetPath, fit: BoxFit.contain)),
            Text(
              '★' * level,
              style: const TextStyle(color: Color(0xFFF5B700), fontSize: 12),
            ),
          ],
        ),
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: _towerColor(type),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF19253A), width: 3),
            boxShadow: const [
              BoxShadow(color: Color(0x66000000), offset: Offset(0, 3)),
            ],
          ),
          child: Icon(_towerIcon(type), color: Colors.white, size: 25),
        ),
        Text(
          '★' * level,
          style: const TextStyle(color: Color(0xFFF5B700), fontSize: 12),
        ),
      ],
    );
  }
}

class _EnemyPawn extends StatelessWidget {
  const _EnemyPawn({required this.enemy});
  final Enemy enemy;
  @override
  Widget build(BuildContext context) {
    final assetPath = _enemyAsset(enemy.type);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 46,
          height: 46,
          child: assetPath != null
              ? Image.asset(assetPath, fit: BoxFit.contain)
              : Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF8A3340),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF351D25),
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    _enemyIcon(enemy.type),
                    color: Colors.white,
                    size: 20,
                  ),
                ),
        ),
        const SizedBox(height: 2),
        SizedBox(
          width: 32,
          child: LinearProgressIndicator(
            value: enemy.health / enemy.maxHealth,
            minHeight: 4,
            color: const Color(0xFFFFD45A),
            backgroundColor: const Color(0xFF5A1A24),
          ),
        ),
      ],
    );
  }
}

class _ArenaTip extends StatelessWidget {
  const _ArenaTip();
  @override
  Widget build(BuildContext context) => const Text(
    'Kartı seç → boş savunma alanına dokun',
    style: TextStyle(
      color: Color(0xFF173136),
      fontWeight: FontWeight.w900,
      fontSize: 10,
    ),
  );
}

class _BattleMessage extends StatelessWidget {
  const _BattleMessage({required this.message});
  final String message;
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    color: const Color(0xFF122543),
    child: Text(
      message,
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: Color(0xFFFFEBC9),
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class _CardDeck extends StatelessWidget {
  const _CardDeck({
    required this.selected,
    required this.points,
    required this.onChanged,
  });
  final TowerType selected;
  final int points;
  final ValueChanged<TowerType> onChanged;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF243960),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'SAVUNMA KARTLARI',
            style: TextStyle(
              color: Color(0xFFFFEBC9),
              fontSize: 11,
              fontWeight: FontWeight.w900,
              letterSpacing: .8,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 105,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: TowerType.values.length,
              separatorBuilder: (_, _) => const SizedBox(width: 9),
              itemBuilder: (context, index) {
                final type = TowerType.values[index];
                final item = towerBlueprints[type]!;
                final assetPath = _towerAsset(type);
                final isSelected = type == selected;
                final affordable = points >= item.cost;
                return GestureDetector(
                  onTap: () => onChanged(type),
                  child: Opacity(
                    opacity: affordable ? 1 : .55,
                    child: Container(
                      width: 92,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: isSelected
                              ? [
                                  _towerColor(type),
                                  _towerColor(type).withValues(alpha: .72),
                                ]
                              : const [Color(0xFFF7E7C5), Color(0xFFD8C19A)],
                        ),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFFFFD85C)
                              : const Color(0xFF132138),
                          width: isSelected ? 3 : 2,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x77000000),
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          assetPath != null
                              ? SizedBox(
                                  height: 32,
                                  child: Image.asset(
                                    assetPath,
                                    fit: BoxFit.contain,
                                  ),
                                )
                              : Icon(
                                  _towerIcon(type),
                                  color: isSelected
                                      ? Colors.white
                                      : _towerColor(type),
                                  size: 28,
                                ),
                          const Spacer(),
                          Text(
                            item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF302118),
                              fontWeight: FontWeight.w900,
                              fontSize: 11,
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.stars_rounded,
                                size: 13,
                                color: Color(0xFFF5B700),
                              ),
                              Text(
                                '${item.cost}',
                                style: TextStyle(
                                  color: isSelected
                                      ? const Color(0xFFFFE39B)
                                      : const Color(0xFF7A4B18),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _BattleControls extends StatelessWidget {
  const _BattleControls({
    required this.state,
    required this.onStart,
    required this.onMap,
  });
  final GameState state;
  final VoidCallback onStart;
  final VoidCallback onMap;
  @override
  Widget build(BuildContext context) => Container(
    color: const Color(0xFF1B2E52),
    padding: const EdgeInsets.fromLTRB(12, 2, 12, 14),
    child: Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onMap,
            icon: const Icon(Icons.map_rounded),
            label: const Text('HARİTA'),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFFFEBC9),
              side: const BorderSide(color: Color(0xFF91A9D0)),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 2,
          child: FilledButton.icon(
            onPressed: state.isWaveActive || state.isDefeated ? null : onStart,
            icon: const Icon(Icons.play_arrow_rounded),
            label: Text(
              state.wave == 0 ? 'DALGAYI BAŞLAT' : '${state.wave + 1}. DALGA',
            ),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFC83E3B),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              side: const BorderSide(color: Color(0xFF6D1E26), width: 2),
              elevation: 4,
            ),
          ),
        ),
      ],
    ),
  );
}

class _RoundIcon extends StatelessWidget {
  const _RoundIcon({required this.icon, required this.color});
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    width: 38,
    height: 38,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    child: Icon(icon, color: Colors.white),
  );
}

Color _cityColor(CityLevel level) => switch (level.chapter) {
  1 => const Color(0xFF008B9B),
  2 => const Color(0xFFE58A35),
  3 => const Color(0xFF8B58B7),
  _ => const Color(0xFFC83E3B),
};
IconData _towerIcon(TowerType type) => switch (type) {
  TowerType.nazarBoncugu => Icons.visibility_rounded,
  TowerType.semaver => Icons.coffee_rounded,
  TowerType.mehter => Icons.music_note_rounded,
  TowerType.yeniceriOkcusu => Icons.architecture_rounded,
  TowerType.sahiTopu => Icons.gps_fixed_rounded,
};

String? _towerAsset(TowerType type) => switch (type) {
  TowerType.nazarBoncugu => 'assets/images/nazar_muhafizi_3d.png',
  TowerType.semaver => 'assets/images/semaver_3d.png',
  TowerType.mehter => 'assets/images/mehter_3d.png',
  TowerType.yeniceriOkcusu => 'assets/images/yeniceri_okcusu_3d.png',
  TowerType.sahiTopu => 'assets/images/sahi_topu_3d.png',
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

String? _enemyAsset(EnemyType type) => switch (type) {
  EnemyType.eserHirsizi => 'assets/images/eser_hirsizi_3d.png',
  EnemyType.betonlasmaGolemi => 'assets/images/betonlasma_golemi_3d.png',
  EnemyType.kacakKazici => null,
};
