import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

import '../domain/istanbul_place.dart';

class PlaceModelViewerScreen extends StatelessWidget {
  const PlaceModelViewerScreen({super.key, required this.place});
  final IstanbulPlace place;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${place.name} · 3D')),
      body: Column(
        children: [
          Expanded(
            child: ModelViewer(
              src: place.model3dUrl!,
              alt: '${place.name} üç boyutlu modeli',
              autoRotate: true,
              cameraControls: true,
              disableZoom: false,
              backgroundColor: const Color(0xFFFFF5E5),
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(22, 10, 22, 26),
            child: Text(
              'Modeli parmağınla sürükleyerek döndür, iki parmakla yakınlaştır veya uzaklaştır.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF855D40),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
