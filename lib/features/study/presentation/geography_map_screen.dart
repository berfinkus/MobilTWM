import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class GeographyMapScreen extends StatefulWidget {
  const GeographyMapScreen({super.key});
  @override
  State<GeographyMapScreen> createState() => _GeographyMapScreenState();
}

class _GeographyMapScreenState extends State<GeographyMapScreen> {
  String _category = 'Tümü';
  static const places = [
    ('Ağrı Dağı', 'Dağ', 39.702, 44.298, 'Türkiye’nin en yüksek dağı.'),
    (
      'Erciyes Dağı',
      'Dağ',
      38.531,
      35.447,
      'Kayseri’de yer alan volkanik dağ.',
    ),
    ('Van Gölü', 'Göl', 38.633, 42.833, 'Türkiye’nin en büyük gölü.'),
    ('Tuz Gölü', 'Göl', 38.765, 33.386, 'İç Anadolu’da bulunan tuzlu göl.'),
    ('Kızılırmak', 'Akarsu', 41.72, 35.94, 'Karadeniz’e dökülen akarsu.'),
    (
      'Fırat Nehri',
      'Akarsu',
      37.2,
      38.32,
      'Güneydoğu Anadolu’dan geçen akarsu.',
    ),
    (
      'Gaziantep baklavası',
      'Yöresel ürün',
      37.066,
      37.383,
      'Gaziantep ile özdeşleşen tatlı.',
    ),
    (
      'Malatya kayısısı',
      'Yöresel ürün',
      38.355,
      38.309,
      'Malatya ile özdeşleşen meyve.',
    ),
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Türkiye coğrafya haritası')),
    body: Column(
      children: [
        SizedBox(
          height: 62,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              for (final category in [
                'Tümü',
                'Dağ',
                'Göl',
                'Akarsu',
                'Yöresel ürün',
              ])
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: _category == category,
                    onSelected: (_) => setState(() => _category = category),
                  ),
                ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Text(
            'Haritayı büyüt, bir işarete dokun. Örnek noktalar gösteriliyor.',
          ),
        ),
        Expanded(
          child: FlutterMap(
            options: const MapOptions(
              initialCenter: LatLng(39, 35),
              initialZoom: 5.3,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.berfinkus.twm.twm_mobile',
              ),
              MarkerLayer(
                markers: [
                  for (final p in places.where(
                    (p) => _category == 'Tümü' || p.$2 == _category,
                  ))
                    Marker(
                      point: LatLng(p.$3, p.$4),
                      width: 48,
                      height: 48,
                      child: IconButton(
                        tooltip: p.$1,
                        icon: Icon(
                          p.$2 == 'Dağ'
                              ? Icons.landscape
                              : p.$2 == 'Göl'
                              ? Icons.water
                              : p.$2 == 'Akarsu'
                              ? Icons.water_drop
                              : Icons.restaurant,
                          color: const Color(0xFF7C1F35),
                          size: 30,
                        ),
                        onPressed: () => showModalBottomSheet<void>(
                          context: context,
                          builder: (_) => SafeArea(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p.$1,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(p.$2),
                                  const SizedBox(height: 8),
                                  Text(p.$5),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const Positioned(
                right: 4,
                bottom: 4,
                child: ColoredBox(
                  color: Colors.white70,
                  child: Text('© OpenStreetMap katkıda bulunanları'),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
