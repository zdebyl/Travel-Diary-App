import 'package:flutter/material.dart';

const _bg = Color(0xFF0C0A12);
const _sand = Color(0xFFF5EDD9);
const _wg = Color(0xFF8C8070);

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Text('My Trips', style: TextStyle(fontSize: 28, color: _sand)),
        ),
      ),
    );
  }
}
