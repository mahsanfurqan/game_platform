import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'app/game/simple_platformer.dart';

void main() {
  runApp(const GameApp());
}

class GameApp extends StatelessWidget {
  const GameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Platformer Adventure',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark, primarySwatch: Colors.blue),
      home: Scaffold(body: GameWidget(game: SimplePlatformerGame())),
    );
  }
}
