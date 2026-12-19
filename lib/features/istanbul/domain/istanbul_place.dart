import 'package:flutter/material.dart';

class IstanbulPlace {
  const IstanbulPlace({
    required this.id,
    required this.name,
    required this.area,
    required this.shortDescription,
    required this.description,
    required this.visitTip,
    required this.icon,
    required this.heroImageUrl,
    required this.galleryImageUrls,
    required this.points,
    this.model3dUrl,
  });

  final String id;
  final String name;
  final String area;
  final String shortDescription;
  final String description;
  final String visitTip;
  final IconData icon;
  final String heroImageUrl;
  final List<String> galleryImageUrls;
  final int points;
  final String? model3dUrl;
}

const buyukadaPierImage =
    'https://commons.wikimedia.org/wiki/Special:FilePath/Adalar%205540.jpg?width=1200';
const ayaYorgiChurchImage =
    'https://commons.wikimedia.org/wiki/Special:FilePath/Adalar%205546.jpg?width=1200';
const ayaYorgiHillImage =
    'https://commons.wikimedia.org/wiki/Special:FilePath/B%C3%BCy%C3%BCkada%20Ayayorgi%20Hill.jpg?width=1200';
const kizKulesiImage =
    'https://commons.wikimedia.org/wiki/Special:FilePath/K%C4%B1z%20kulesi%20istanbul.jpg?width=1200';
const kizKulesiModel =
    'https://cdn.mint.gg/owned-artifacts/1cde14def3cbeae053944d166f888010336255e161de4872aba3fb260aad6b29';

const adalarPlaces = <IstanbulPlace>[
  IstanbulPlace(
    id: 'buyukada-pier',
    name: 'Büyükada İskelesi',
    area: 'Adalar · Büyükada',
    shortDescription: 'Vapurdan inince adanın ilk karşılaması.',
    description:
        'Büyükada İskelesi, adaya deniz yoluyla gelen ziyaretçilerin başlangıç noktasıdır. Sahile indiğinde ada sokaklarına, kafelere ve yürüyüş rotalarına ulaşabilirsin.',
    visitTip: 'Vapur seferi sonrası sahilde kısa bir yürüyüşle keşfe başla.',
    icon: Icons.directions_boat_rounded,
    heroImageUrl: buyukadaPierImage,
    galleryImageUrls: [buyukadaPierImage, ayaYorgiHillImage],
    points: 60,
  ),
  IstanbulPlace(
    id: 'aya-yorgi-monastery',
    name: 'Aya Yorgi Manastırı',
    area: 'Adalar · Büyükada',
    shortDescription: 'Adanın simgesel tarihi duraklarından biri.',
    description:
        'Aya Yorgi Manastırı, Büyükada’nın yüksek noktalarından birinde yer alan tarihî bir ziyaret noktasıdır. Yol boyunca ada manzaraları eşlik eder.',
    visitTip: 'Yokuşlu yürüyüş için rahat ayakkabı ve su almayı unutma.',
    icon: Icons.church_rounded,
    heroImageUrl: ayaYorgiChurchImage,
    galleryImageUrls: [ayaYorgiChurchImage, ayaYorgiHillImage],
    points: 90,
  ),
  IstanbulPlace(
    id: 'aya-yorgi-hill',
    name: 'Aya Yorgi Tepesi',
    area: 'Adalar · Büyükada',
    shortDescription: 'Marmara manzarası için yüksek bir seyir noktası.',
    description:
        'Aya Yorgi Tepesi, Büyükada’da manzara izlemek ve gezi günlüğüne bir anı eklemek için öne çıkan duraklardan biridir.',
    visitTip: 'Açık havada gün batımına yakın saatleri tercih edebilirsin.',
    icon: Icons.landscape_rounded,
    heroImageUrl: ayaYorgiHillImage,
    galleryImageUrls: [ayaYorgiHillImage, ayaYorgiChurchImage],
    points: 100,
  ),
];

const uskudarPlaces = <IstanbulPlace>[
  IstanbulPlace(
    id: 'kiz-kulesi',
    name: 'Kız Kulesi',
    area: 'Üsküdar · Salacak',
    shortDescription: 'Boğazın üzerindeki simgesel İstanbul yapısı.',
    description:
        'Kız Kulesi, Üsküdar açıklarında küçük bir adacık üzerinde yer alan İstanbul simgelerinden biridir. Bu detay sayfasında fotoğraflarını inceleyip üç boyutlu modeli farklı açılardan döndürebilirsin.',
    visitTip:
        'Salacak sahilinden kuleyi karşıdan izlemek için gün batımına yakın saatleri deneyebilirsin.',
    icon: Icons.account_balance_rounded,
    heroImageUrl: kizKulesiImage,
    galleryImageUrls: [kizKulesiImage, kizKulesiImage],
    points: 120,
    model3dUrl: kizKulesiModel,
  ),
];
