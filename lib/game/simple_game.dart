import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

/// Game sederhana "Tap the Ball"
/// Pemain harus mengetuk bola yang bergerak untuk mendapat skor
class SimpleGame extends FlameGame with TapDetector {
  late TextComponent scoreText;
  int score = 0;
  late Ball ball;

  @override
  Color backgroundColor() => const Color(0xFF2A2A2A);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Tambahkan skor di pojok kiri atas
    scoreText = TextComponent(
      text: 'Skor: 0',
      position: Vector2(20, 20),
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.white,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    add(scoreText);

    // Tambahkan bola
    ball = Ball(gameSize: size);
    add(ball);

    // Tambahkan instruksi
    final instruction = TextComponent(
      text: 'Ketuk bola untuk dapat skor!',
      position: Vector2(size.x / 2, size.y - 50),
      anchor: Anchor.center,
      textRenderer: TextPaint(
        style: const TextStyle(color: Colors.white70, fontSize: 20),
      ),
    );
    add(instruction);
  }

  @override
  void onTapDown(TapDownInfo info) {
    super.onTapDown(info);

    // Cek apakah tap mengenai bola
    final tapPosition = info.eventPosition.global;
    if (ball.containsPoint(tapPosition)) {
      score++;
      scoreText.text = 'Skor: $score';

      // Reset posisi bola ke lokasi acak
      ball.resetPosition();

      // Tambah kecepatan setiap 5 skor
      if (score % 5 == 0) {
        ball.increaseSpeed();
      }
    }
  }
}

/// Komponen bola yang bergerak
class Ball extends PositionComponent with HasGameRef<SimpleGame> {
  Ball({required this.gameSize})
    : super(size: Vector2.all(60), anchor: Anchor.center);

  final Vector2 gameSize;
  late Vector2 velocity;
  final Random random = Random();
  final Paint paint = Paint()..color = Colors.orange;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    resetPosition();
  }

  void resetPosition() {
    // Posisi acak
    position = Vector2(
      random.nextDouble() * (gameSize.x - size.x) + size.x / 2,
      random.nextDouble() * (gameSize.y - size.y - 100) + size.y / 2 + 50,
    );

    // Kecepatan acak
    velocity = Vector2(
      (random.nextDouble() - 0.5) * 200,
      (random.nextDouble() - 0.5) * 200,
    );
  }

  void increaseSpeed() {
    velocity *= 1.2;
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Update posisi
    position += velocity * dt;

    // Pantulkan bola jika menabrak tepi
    if (position.x <= size.x / 2 || position.x >= gameSize.x - size.x / 2) {
      velocity.x = -velocity.x;
      position.x = position.x.clamp(size.x / 2, gameSize.x - size.x / 2);
    }

    if (position.y <= size.y / 2 + 50 ||
        position.y >= gameSize.y - size.y / 2 - 50) {
      velocity.y = -velocity.y;
      position.y = position.y.clamp(
        size.y / 2 + 50,
        gameSize.y - size.y / 2 - 50,
      );
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    // Gambar bola sebagai lingkaran
    canvas.drawCircle(Offset(size.x / 2, size.y / 2), size.x / 2, paint);

    // Tambahkan highlight untuk efek 3D
    final highlightPaint = Paint()..color = Colors.white.withOpacity(0.3);
    canvas.drawCircle(
      Offset(size.x / 2 - 10, size.y / 2 - 10),
      size.x / 4,
      highlightPaint,
    );
  }
}
