import 'package:flutter_test/flutter_test.dart';
import 'package:twm_mobile/features/explore/application/game_controller.dart';
import 'package:twm_mobile/features/explore/domain/city.dart';

void main() {
  test('rota durakları puan kazandırır ve rota sonunda rozet eklenir', () {
    final game = GameController();
    game.selectCity(cities.first);

    game.advanceRoute();
    game.advanceRoute();
    game.advanceRoute();

    expect(game.points, 250);
    expect(game.completedRoutes, 1);
    expect(game.isRouteComplete, isTrue);
  });

  test('aynı yer ikinci kez ziyaret edilince puan tekrar eklenmez', () {
    final game = GameController();

    game.visitPlace('buyukada-iskele', 60);
    game.visitPlace('buyukada-iskele', 60);

    expect(game.points, 60);
    expect(game.visitedPlaces, 1);
  });
}
