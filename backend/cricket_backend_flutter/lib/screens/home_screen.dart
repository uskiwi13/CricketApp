


import 'package:flutter/material.dart';
import '../main.dart';
import '../models/player.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final team = [
      Player(607, "Player 0607", 707.37, 649.88, 516.50),
      Player(555, "Player 0555", 689.05, 482.19, 539.67),
      Player(4564, "Player 4564", 688.11, 580.50, 554.67),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Team"),
actions: [
  IconButton(
    icon: const Icon(Icons.logout),
    onPressed: () {
      Navigator.pushReplacementNamed(context, '/');
    },
  )
],

      ),
      body: ListView.builder(
        itemCount: team.length,
        itemBuilder: (context, index) {
          final p = team[index];
          return ListTile(
            title: Text(p.name),
            subtitle: Text(
              "Bat: ${p.batSkill.toStringAsFixed(1)}  "
              "Bowl: ${p.bowlSkill.toStringAsFixed(1)}",
            ),
          );
        },
      ),
    );
  }
}


