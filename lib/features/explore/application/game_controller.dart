import 'package:flutter/foundation.dart';

import '../domain/city.dart';

class GameController extends ChangeNotifier {
  City? _selectedCity;
  int _completedStops = 0;
  int _points = 0;
  final Set<String> _completedCityIds = <String>{};

  City? get selectedCity => _selectedCity;
  int get completedStops => _completedStops;
  int get points => _points;
  int get completedRoutes => _completedCityIds.length;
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
}
