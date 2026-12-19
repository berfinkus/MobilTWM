import 'package:flutter/foundation.dart';

import '../domain/city.dart';

class GameController extends ChangeNotifier {
  City? _selectedCity;
  int _completedStops = 0;
  int _points = 0;
  final Set<String> _completedCityIds = <String>{};
  final Set<String> _visitedPlaceIds = <String>{};

  City? get selectedCity => _selectedCity;
  int get completedStops => _completedStops;
  int get points => _points;
  int get completedRoutes => _completedCityIds.length;
  int get visitedPlaces => _visitedPlaceIds.length;
  bool get hasActiveRoute => _selectedCity != null;
  bool get isRouteComplete =>
      _selectedCity != null && _completedStops == _selectedCity!.stops.length;

  void selectCity(City city) {
    _selectedCity = city;
    _completedStops = 0;
    notifyListeners();
  }

  void advanceRoute() {
    final city = _selectedCity;
    if (city == null || isRouteComplete) return;

    _completedStops += 1;
    _points += 50;
    if (_completedStops == city.stops.length &&
        _completedCityIds.add(city.id)) {
      _points += 100;
    }
    notifyListeners();
  }

  bool isPlaceVisited(String placeId) => _visitedPlaceIds.contains(placeId);

  void visitPlace(String placeId, int points) {
    if (_visitedPlaceIds.add(placeId)) {
      _points += points;
      notifyListeners();
    }
  }
}
