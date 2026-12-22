import 'main_monument.dart';

/// Türkiye haritasındaki oynanabilir bölüm tanımıdır.
class CityLevel {
  const CityLevel({
    required this.id,
    required this.cityName,
    required this.chapter,
    required this.monument,
    this.pathLength = 100,
  });

  final String id;
  final String cityName;
  final int chapter;
  final MainMonument monument;
  final double pathLength;
}

const istanbulLevel = CityLevel(
  id: 'istanbul-kiz-kulesi',
  cityName: 'İstanbul',
  chapter: 1,
  monument: MainMonument.kizKulesi,
);

const kapadokyaLevel = CityLevel(
  id: 'kapadokya-peribacalari',
  cityName: 'Kapadokya',
  chapter: 2,
  monument: MainMonument.peribacalari,
);

const izmirLevel = CityLevel(
  id: 'izmir-saat-kulesi',
  cityName: 'İzmir',
  chapter: 3,
  monument: MainMonument.izmirSaatKulesi,
);

const malatyaLevel = CityLevel(
  id: 'malatya-arslantepe',
  cityName: 'Malatya',
  chapter: 4,
  monument: MainMonument.arslantepe,
);

const playableLevels = [
  istanbulLevel,
  kapadokyaLevel,
  izmirLevel,
  malatyaLevel,
];
