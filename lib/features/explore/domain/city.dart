import 'package:flutter/material.dart';

class City {
  const City({
    required this.id,
    required this.name,
    required this.tagline,
    required this.icon,
    required this.cardColor,
    required this.routeName,
    required this.routeDescription,
    required this.stops,
  });

  final String id;
  final String name;
  final String tagline;
  final IconData icon;
  final Color cardColor;
  final String routeName;
  final String routeDescription;
  final List<RouteStop> stops;
}

class RouteStop {
  const RouteStop({required this.name, required this.note, required this.icon});

  final String name;
  final String note;
  final IconData icon;
}

const cities = <City>[
  City(
    id: 'istanbul',
    name: 'İstanbul',
    tagline: 'Vapur, sokaklar ve iki kıta',
    icon: Icons.sailing_rounded,
    cardColor: Color(0xFFF4D5BC),
    routeName: 'Büyükada günübirlik keşif',
    routeDescription:
        'Karaköy’den denize açılıp Büyükada sokaklarına ulaşıyorsun.',
    stops: [
      RouteStop(
        name: 'Karaköy',
        note: 'Rota başlangıcına ulaş.',
        icon: Icons.location_on_rounded,
      ),
      RouteStop(
        name: 'Kabataş',
        note: 'Vapura binmek için sahile ilerle.',
        icon: Icons.directions_walk_rounded,
      ),
      RouteStop(
        name: 'Büyükada',
        note: 'Ada anını kaydet ve rozeti kazan.',
        icon: Icons.directions_boat_rounded,
      ),
    ],
  ),
  City(
    id: 'ankara',
    name: 'Ankara',
    tagline: 'Başkentte tarih rotası',
    icon: Icons.account_balance_rounded,
    cardColor: Color(0xFFF3DEB2),
    routeName: 'Anıtkabir ve Ankara Kalesi',
    routeDescription: 'Başkentte iki simgesel durağı tamamla.',
    stops: [
      RouteStop(
        name: 'Kızılay',
        note: 'Şehir merkezinde başlangıç yap.',
        icon: Icons.location_on_rounded,
      ),
      RouteStop(
        name: 'Anıtkabir',
        note: 'Tarih durağını keşfet.',
        icon: Icons.account_balance_rounded,
      ),
      RouteStop(
        name: 'Ankara Kalesi',
        note: 'Manzarayı gör ve rotayı bitir.',
        icon: Icons.castle_rounded,
      ),
    ],
  ),
  City(
    id: 'izmir',
    name: 'İzmir',
    tagline: 'Kordon’da deniz havası',
    icon: Icons.waves_rounded,
    cardColor: Color(0xFFCBE8E1),
    routeName: 'Kordon gün batımı rotası',
    routeDescription: 'Kordon’dan Alsancak’a sahil boyunca ilerle.',
    stops: [
      RouteStop(
        name: 'Konak Meydanı',
        note: 'Saat Kulesi ile başla.',
        icon: Icons.location_on_rounded,
      ),
      RouteStop(
        name: 'Kordon',
        note: 'Sahilde yürüyüş yap.',
        icon: Icons.directions_walk_rounded,
      ),
      RouteStop(
        name: 'Alsancak',
        note: 'Gün batımını kaydet.',
        icon: Icons.wb_twilight_rounded,
      ),
    ],
  ),
  City(
    id: 'eskisehir',
    name: 'Eskişehir',
    tagline: 'Porsuk ve renkli sokaklar',
    icon: Icons.tram_rounded,
    cardColor: Color(0xFFE5D8EF),
    routeName: 'Odunpazarı keşfi',
    routeDescription: 'Porsuk kıyısından tarihi Odunpazarı’na git.',
    stops: [
      RouteStop(
        name: 'Porsuk Çayı',
        note: 'Şehir merkezinde başlangıç yap.',
        icon: Icons.location_on_rounded,
      ),
      RouteStop(
        name: 'Adalar',
        note: 'Tramvayla şehir turu yap.',
        icon: Icons.tram_rounded,
      ),
      RouteStop(
        name: 'Odunpazarı',
        note: 'Renkli sokakları keşfet.',
        icon: Icons.photo_camera_rounded,
      ),
    ],
  ),
  City(
    id: 'kapadokya',
    name: 'Kapadokya',
    tagline: 'Vadiler ve gün doğumu',
    icon: Icons.landscape_rounded,
    cardColor: Color(0xFFF0D0C2),
    routeName: 'Göreme gün doğumu',
    routeDescription: 'Vadi yürüyüşünü tamamla, gün doğumunu yakala.',
    stops: [
      RouteStop(
        name: 'Göreme',
        note: 'Vadi rotasına başla.',
        icon: Icons.location_on_rounded,
      ),
      RouteStop(
        name: 'Aşk Vadisi',
        note: 'Yürüyüş durağını keşfet.',
        icon: Icons.hiking_rounded,
      ),
      RouteStop(
        name: 'Uçhisar',
        note: 'Manzarayı izle ve rozetini al.',
        icon: Icons.wb_sunny_rounded,
      ),
    ],
  ),
];
