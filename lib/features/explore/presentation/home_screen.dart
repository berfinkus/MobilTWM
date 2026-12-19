import 'package:flutter/material.dart';

const _ink = Color(0xFF2E2522);
const _muted = Color(0xFF796C64);
const _coral = Color(0xFFC84A31);
const _orange = Color(0xFFF39A43);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _TopBar(),
              const SizedBox(height: 28),
              const Text(
                'Bugün nereye\ngidiyoruz?',
                style: TextStyle(
                  color: _ink,
                  fontSize: 34,
                  height: 1.05,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.1,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Bir şehir seç, gerçek ulaşım rotalarını takip et ve anılarını biriktir.',
                style: TextStyle(color: _muted, fontSize: 15, height: 1.45),
              ),
              const SizedBox(height: 24),
              const _FeaturedRouteCard(),
              const SizedBox(height: 28),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Keşfe açık şehirler',
                    style: TextStyle(
                      color: _ink,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text('5 şehir', style: TextStyle(color: _coral, fontWeight: FontWeight.w800)),
                ],
              ),
              const SizedBox(height: 14),
              const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _CityChip(name: 'İstanbul', icon: Icons.sailing_rounded, color: Color(0xFFF4D5BC)),
                    SizedBox(width: 12),
                    _CityChip(name: 'Ankara', icon: Icons.account_balance_rounded, color: Color(0xFFF3DEB2)),
                    SizedBox(width: 12),
                    _CityChip(name: 'İzmir', icon: Icons.waves_rounded, color: Color(0xFFCBE8E1)),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              const _JourneyStatus(),
              const SizedBox(height: 26),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.explore_rounded),
                  label: const Text('Şehirleri keşfet'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: const BoxDecoration(color: Color(0xFF2E2522), shape: BoxShape.circle),
          child: const Icon(Icons.route_rounded, color: Colors.white),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('TWM', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: .5)),
              Text('Travel With Me', style: TextStyle(color: _muted, fontSize: 12)),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(color: const Color(0xFFFFE8D2), borderRadius: BorderRadius.circular(14)),
          child: const Row(
            children: [
              Icon(Icons.wb_sunny_rounded, size: 18, color: Color(0xFFBD631D)),
              SizedBox(width: 5),
              Text('22°', style: TextStyle(fontWeight: FontWeight.w800)),
            ],
          ),
        ),
      ],
    );
  }
}

class _FeaturedRouteCard extends StatelessWidget {
  const _FeaturedRouteCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [_coral, _orange],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: const [BoxShadow(color: Color(0x336D2B1B), blurRadius: 22, offset: Offset(0, 12))],
      ),
      child: Stack(
        children: [
          const Positioned(right: -10, top: -15, child: Icon(Icons.explore_rounded, size: 138, color: Color(0x22FFFFFF))),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                decoration: BoxDecoration(color: const Color(0x2AFFFFFF), borderRadius: BorderRadius.circular(99)),
                child: const Text('ÖNERİLEN ROTA', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: .8)),
              ),
              const SizedBox(height: 30),
              const Text('Büyükada\ngünübirlik keşif', style: TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.w900, height: 1.08)),
              const SizedBox(height: 10),
              const Text('Karaköy → Kabataş → vapur → Büyükada', style: TextStyle(color: Color(0xFFFDF0E8), fontSize: 14)),
              const SizedBox(height: 22),
              const Row(
                children: [
                  _RoundRouteIcon(icon: Icons.directions_walk_rounded),
                  _RouteLine(),
                  _RoundRouteIcon(icon: Icons.directions_boat_rounded),
                  _RouteLine(),
                  _RoundRouteIcon(icon: Icons.photo_camera_outlined),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoundRouteIcon extends StatelessWidget {
  const _RoundRouteIcon({required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
        width: 34,
        height: 34,
        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        child: Icon(icon, color: _coral, size: 18),
      );
}

class _RouteLine extends StatelessWidget {
  const _RouteLine();

  @override
  Widget build(BuildContext context) => const Expanded(child: Divider(color: Color(0x99FFFFFF), thickness: 1.5, indent: 7, endIndent: 7));
}

class _CityChip extends StatelessWidget {
  const _CityChip({required this.name, required this.icon, required this.color});
  final String name;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 122,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(22)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: _ink, size: 30),
          const SizedBox(height: 28),
          Text(name, style: const TextStyle(color: _ink, fontWeight: FontWeight.w900, fontSize: 16)),
          const SizedBox(height: 3),
          const Text('Rota hazır', style: TextStyle(color: _muted, fontSize: 12)),
        ],
      ),
    );
  }
}

class _JourneyStatus extends StatelessWidget {
  const _JourneyStatus();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFF0DFD4)),
      ),
      child: const Row(
        children: [
          CircleAvatar(backgroundColor: Color(0xFFFFE8D2), child: Icon(Icons.local_fire_department_rounded, color: Color(0xFFC84A31))),
          SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Yolculuğun başlıyor', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                SizedBox(height: 3),
                Text('İlk rotanı seçerek 50 puan kazan.', style: TextStyle(color: _muted, fontSize: 13)),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_rounded, color: _coral),
        ],
      ),
    );
  }
}
