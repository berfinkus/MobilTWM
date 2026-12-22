import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/entities/city_level.dart';
import '../domain/entities/defense_tower.dart';
import '../domain/entities/game_state.dart';
import '../domain/game_engine.dart';

/// Arayüz, motoru yalnızca bu Cubit üzerinden yönlendirir.
class GameCubit extends Cubit<GameState> {
  GameCubit([CityLevel level = istanbulLevel])
    : this._(GameEngine(level: level));

  GameCubit._(this._engine) : super(_engine.state);

  GameEngine _engine;
  Timer? _clock;

  void selectLevel(CityLevel level) {
    _clock?.cancel();
    _engine = GameEngine(level: level);
    emit(_engine.state);
  }

  void placeTower(TowerType type, double position) {
    _engine.placeTower(type, position);
    emit(_engine.state);
  }

  void startWave() {
    if (!_engine.startNextWave()) return;
    emit(_engine.state);
    _clock?.cancel();
    _clock = Timer.periodic(const Duration(milliseconds: 300), (_) {
      final current = _engine.tick(.3);
      emit(current);
      if (!current.isWaveActive) _clock?.cancel();
    });
  }

  @override
  Future<void> close() {
    _clock?.cancel();
    return super.close();
  }
}
