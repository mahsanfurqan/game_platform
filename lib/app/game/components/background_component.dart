import 'package:flame/components.dart';
import 'package:flutter/material.dart';

/// Background sederhana dengan gradient
class BackgroundComponent extends PositionComponent {
  BackgroundComponent()
    : super(position: Vector2.zero(), size: Vector2(3000, 800), priority: -100);

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    // Gradient sky background
    final gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFF87CEEB), // Sky blue
        Color(0xFFE0F6FF), // Light blue
      ],
    );

    final paint =
        Paint()
          ..shader = gradient.createShader(Rect.fromLTWH(0, 0, size.x, size.y));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.x, size.y), paint);
  }
}
