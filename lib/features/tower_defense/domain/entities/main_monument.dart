/// Şehir sonunda korunacak ana yapı ve can bilgisi.
class MainMonument {
  const MainMonument({
    required this.id,
    required this.name,
    required this.maxHealth,
  });

  final String id;
  final String name;
  final int maxHealth;

  static const kizKulesi = MainMonument(
    id: 'kiz-kulesi',
    name: 'Kız Kulesi',
    maxHealth: 100,
  );
  static const peribacalari = MainMonument(
    id: 'peribacalari',
    name: 'Peribacaları',
    maxHealth: 110,
  );
  static const izmirSaatKulesi = MainMonument(
    id: 'izmir-saat-kulesi',
    name: 'İzmir Saat Kulesi',
    maxHealth: 105,
  );
  static const arslantepe = MainMonument(
    id: 'arslantepe',
    name: 'Arslantepe Höyüğü',
    maxHealth: 120,
  );
}
