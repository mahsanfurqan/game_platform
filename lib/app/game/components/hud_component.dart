import 'package:flame/components.dart';
import 'package:flutter/material.dart';

/// HUD Component untuk menampilkan score dan info game
class HudComponent extends PositionComponent with HasGameRef {
  HudComponent() : super(priority: 100);

  late TextComponent scoreText;
  int _score = 0;

  int get score => _score;

  set score(int value) {
    _score = value;
    scoreText.text = 'Score: $_score';
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Score text
    scoreText = TextComponent(
      text: 'Score: 0',
      position: Vector2(20, 20),
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.white,
          fontSize: 32,
          fontWeight: FontWeight.bold,
          shadows: [
            Shadow(color: Colors.black, offset: Offset(2, 2), blurRadius: 4),
          ],
        ),
      ),
    );
    add(scoreText);

    // Controls instruction
    final controls = TextComponent(
      text: 'Arrow Keys / WASD to move • Space to Jump',
      position: Vector2(20, 60),
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 16,
          shadows: [
            Shadow(color: Colors.black, offset: Offset(1, 1), blurRadius: 2),
          ],
        ),
      ),
    );
    add(controls);
  }

  void addScore(int points) {
    score += points;
  }
}
