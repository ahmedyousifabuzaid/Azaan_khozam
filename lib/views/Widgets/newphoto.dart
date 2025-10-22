import 'dart:async';

import 'package:flutter/material.dart';
import 'package:khozam/Modal/alaram_Azan.dart';

class Imagemosque extends StatefulWidget {
  const Imagemosque({super.key});

  @override
  State<Imagemosque> createState() => _ImagemosqueState();
}

class _ImagemosqueState extends State<Imagemosque> {
  final images = [
    'assets/Mosque1.jpg',
    'assets/qebla.jpg',
    'assets/Mosque3.jpg',
  ];
  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startphoto();
  }

  void _startphoto() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      setState(() {
        _currentIndex = (_currentIndex + 1) % images.length;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => stopaudio(),
      child: SizedBox(
        width: 300,
        height: 300,
        child: Image.asset(
          gaplessPlayback: true,
          images[_currentIndex],
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
