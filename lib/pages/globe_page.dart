import 'package:flutter/material.dart';
import 'package:flutter_earth_globe/flutter_earth_globe.dart';
import 'package:flutter_earth_globe/flutter_earth_globe_controller.dart';

void main() {
  runApp(const MaterialApp(home: GlobePage()));
}

class GlobePage extends StatefulWidget {
  const GlobePage({super.key});

  @override
  State<GlobePage> createState() => _GlobePageState();
}

class _GlobePageState extends State<GlobePage> {
  late FlutterEarthGlobeController _controller;

  @override
  void initState() {
    super.initState();

    _controller = FlutterEarthGlobeController(
      isRotating: true,
      rotationSpeed: 0.1,
      surface: const NetworkImage(
        'https://raw.githubusercontent.com/Pana-g/flutter_earth_globe/main/example/assets/2k_earth_day.jpg',
      ),
      background: const NetworkImage(
        'https://raw.githubusercontent.com/Pana-g/flutter_earth_globe/main/example/assets/2k_stars.jpg',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: FlutterEarthGlobe(controller: _controller, radius: 150),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
