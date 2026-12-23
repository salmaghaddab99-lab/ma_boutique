import 'package:flutter/material.dart';

class AproposPage extends StatelessWidget {
  const AproposPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos')),
      body: const Center(
        child: Column(
          children: [
            SizedBox(height: 40),
            CircleAvatar(
              radius: 65,
              backgroundImage: AssetImage('assets/avatar.png'),
            ),
            SizedBox(height: 16),
            Text(
              'Salma Ghaddab',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text('3e licence GL, groupe C'),
          ],
        ),
      ),
    );
  }
}
