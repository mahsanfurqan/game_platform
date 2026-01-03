import 'dart:math' as math;
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/flame.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Simple Platformer Game yang bekerja dengan Assets
class SimplePlatformerGame extends FlameGame with KeyboardEvents {
  late Player player;
  late ScoreText scoreText;
  int score = 0;

  final List<Platform> platforms = [];
  final List<Coin> coins = [];

  @override
  Color backgroundColor() => const Color(0xFF87CEEB);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Add score
    scoreText = ScoreText();
    add(scoreText);

    // Create platforms
    _createPlatforms();

    // Create coins
    _createCoins();

    // Add player
    player = Player(position: Vector2(100, 100));
    add(player);

    // Camera will follow player automatically in Flame
  }

  void _createPlatforms() {
    // Ground
    for (double x = 0; x < 2000; x += 100) {
      final platform = Platform(
        position: Vector2(x, 550),
        size: Vector2(100, 50),
      );
      add(platform);
      platforms.add(platform);
    }

    // Floating platforms
    add(Platform(position: Vector2(300, 400), size: Vector2(150, 30)));
    add(Platform(position: Vector2(500, 300), size: Vector2(150, 30)));
    add(Platform(position: Vector2(750, 350), size: Vector2(150, 30)));
    add(Platform(position: Vector2(1000, 250), size: Vector2(150, 30)));
    add(Platform(position: Vector2(1300, 400), size: Vector2(200, 30)));
    add(Platform(position: Vector2(1600, 300), size: Vector2(150, 30)));
  }

  void _createCoins() {
    final coinPositions = [
      Vector2(350, 350),
      Vector2(550, 250),
      Vector2(800, 300),
      Vector2(1050, 200),
      Vector2(1400, 350),
    ];

    for (final pos in coinPositions) {
      final coin = Coin(position: pos);
      add(coin);
      coins.add(coin);
    }
  }

  void collectCoin(Coin coin) {
    score += 10;
    scoreText.updateScore(score);
    coin.removeFromParent();
    coins.remove(coin);
  }

  @override
  KeyEventResult onKeyEvent(
    KeyEvent event,
    Set<LogicalKeyboardKey> keysPressed,
  ) {
    player.handleKeys(keysPressed);
    return KeyEventResult.handled;
  }
}

/// Player Component with Static Sprite
class Player extends SpriteComponent {
  Player({required Vector2 position})
    : super(
        position: position,
        size: Vector2(80, 80), // Ukuran player
        anchor: Anchor.center,
      );

  Vector2 velocity = Vector2.zero();
  bool isOnGround = false;
  final double speed = 200;
  final double jumpForce = -400;
  final double gravity = 800;

  bool moveLeft = false;
  bool moveRight = false;
  bool jumpPressed = false;
  bool wasJumpPressed = false;
  bool facingRight = true;
  bool spriteLoaded = false;

  int jumpsRemaining = 2;
  final int maxJumps = 2;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    try {
      sprite = await Sprite.load('player/player_default.png');
      spriteLoaded = true;
      print('Player sprite loaded successfully');
    } catch (e) {
      print('Failed to load player sprite: $e');
      spriteLoaded = false;
    }
  }

  @override
  void render(Canvas canvas) {
    if (spriteLoaded) {
      super.render(canvas);
    } else {
      // Fallback - render kotak biru kalau sprite gagal
      final bodyPaint = Paint()..color = Colors.blue;
      canvas.drawRect(Rect.fromLTWH(0, 0, size.x, size.y), bodyPaint);

      // Kepala
      final headPaint = Paint()..color = Colors.lightBlue;
      canvas.drawCircle(Offset(size.x / 2, 10), 8, headPaint);
    }
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Horizontal movement
    velocity.x = 0;
    if (moveLeft) {
      velocity.x = -speed;
      if (facingRight) {
        flipHorizontallyAroundCenter();
        facingRight = false;
      }
    }
    if (moveRight) {
      velocity.x = speed;
      if (!facingRight) {
        flipHorizontallyAroundCenter();
        facingRight = true;
      }
    }

    // Apply gravity
    velocity.y += gravity * dt;

    // Double Jump - detect button press (not hold)
    if (jumpPressed && !wasJumpPressed && jumpsRemaining > 0) {
      velocity.y = jumpForce;
      jumpsRemaining--;
    }
    wasJumpPressed = jumpPressed;

    final game = parent as SimplePlatformerGame;

    // Move horizontally
    position.x += velocity.x * dt;

    // Move vertically
    position.y += velocity.y * dt;

    // Check collisions after movement
    isOnGround = false;

    for (final platform in game.platforms) {
      if (_checkCollision(platform)) {
        final playerLeft = position.x - size.x / 2;
        final playerRight = position.x + size.x / 2;
        final playerBottom = position.y + size.y / 2;
        final playerTop = position.y - size.y / 2;

        final platformLeft = platform.position.x - platform.size.x / 2;
        final platformRight = platform.position.x + platform.size.x / 2;
        final platformTop = platform.position.y - platform.size.y / 2;
        final platformBottom = platform.position.y + platform.size.y / 2;

        // Calculate overlaps
        final overlapLeft = playerRight - platformLeft;
        final overlapRight = platformRight - playerLeft;
        final overlapTop = playerBottom - platformTop;
        final overlapBottom = platformBottom - playerTop;

        // Find minimum overlap
        final minOverlap = [
          overlapLeft,
          overlapRight,
          overlapTop,
          overlapBottom,
        ].reduce((a, b) => a < b ? a : b);

        // Resolve collision based on smallest overlap
        if (minOverlap == overlapTop && velocity.y > 0) {
          // Landing from above
          position.y = platformTop - size.y / 2;
          velocity.y = 0;
          isOnGround = true;
          jumpsRemaining = maxJumps;
        } else if (minOverlap == overlapBottom && velocity.y < 0) {
          // Hitting from below
          position.y = platformBottom + size.y / 2;
          velocity.y = 0;
        } else if (minOverlap == overlapLeft) {
          // Hitting from left
          position.x = platformLeft - size.x / 2;
          velocity.x = 0;
        } else if (minOverlap == overlapRight) {
          // Hitting from right
          position.x = platformRight + size.x / 2;
          velocity.x = 0;
        }
      }
    }

    // Check coin collisions
    for (final coin in [...game.coins]) {
      if (_isCollidingWith(coin)) {
        game.collectCoin(coin);
      }
    }

    // Keep in bounds
    if (position.y > 600) {
      position.y = 100;
      velocity.y = 0;
    }

    position.x = position.x.clamp(20, 1980);
  }

  bool _isCollidingWith(PositionComponent other) {
    return toRect().overlaps(other.toRect());
  }

  bool _checkCollision(PositionComponent other) {
    final rect1 = toRect();
    final rect2 = other.toRect();
    return rect1.overlaps(rect2);
  }

  void handleKeys(Set<LogicalKeyboardKey> keys) {
    moveLeft =
        keys.contains(LogicalKeyboardKey.arrowLeft) ||
        keys.contains(LogicalKeyboardKey.keyA);
    moveRight =
        keys.contains(LogicalKeyboardKey.arrowRight) ||
        keys.contains(LogicalKeyboardKey.keyD);
    jumpPressed =
        keys.contains(LogicalKeyboardKey.space) ||
        keys.contains(LogicalKeyboardKey.arrowUp) ||
        keys.contains(LogicalKeyboardKey.keyW);
  }
}

/// Platform Component with Tile Sprite
class Platform extends SpriteComponent {
  Platform({required Vector2 position, required Vector2 size})
    : super(position: position, size: size, anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    try {
      sprite = await Sprite.load('tiles/tile_01.png');
    } catch (e) {
      print('Failed to load tile sprite: $e');
    }
  }
}

/// Coin Component with Sprite
class Coin extends SpriteComponent {
  Coin({required Vector2 position})
    : super(position: position, size: Vector2(32, 32), anchor: Anchor.center);

  double time = 0;
  double baseY = 0;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    baseY = position.y;

    try {
      sprite = await Sprite.load('collectibles/coin_default.png');
    } catch (e) {
      print('Failed to load coin sprite: $e');
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    time += dt;
    position.y = baseY + math.sin(time * 3) * 5;
  }
}

/// Score Display
class ScoreText extends TextComponent {
  ScoreText()
    : super(
        text: 'Score: 0',
        position: Vector2(20, 20),
        textRenderer: TextPaint(
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(color: Colors.black, offset: Offset(2, 2), blurRadius: 4),
            ],
          ),
        ),
      );

  void updateScore(int score) {
    text = 'Score: $score';
  }
}
