import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/flame.dart';
import 'package:flutter/services.dart';
import '../constants/game_constants.dart';
import '../enums/player_state.dart';
import 'platform_component.dart';

/// Player Component dengan animasi dan physics
class PlayerComponent extends SpriteAnimationGroupComponent
    with HasGameRef, CollisionCallbacks, KeyboardHandler {
  PlayerComponent({required Vector2 position})
    : super(
        position: position,
        size: Vector2.all(GameConstants.tileSize),
        anchor: Anchor.center,
      );

  // Player properties
  Vector2 velocity = Vector2.zero();
  bool isOnGround = false;
  Direction direction = Direction.right;
  PlayerState currentState = PlayerState.idle;

  // Input states
  bool moveLeft = false;
  bool moveRight = false;
  bool jump = false;

  late final SpriteAnimation idleAnimation;
  late final SpriteAnimation runAnimation;
  late final SpriteAnimation jumpAnimation;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    await _loadAnimations();

    animations = {
      PlayerState.idle: idleAnimation,
      PlayerState.running: runAnimation,
      PlayerState.jumping: jumpAnimation,
      PlayerState.falling: jumpAnimation,
    };

    current = PlayerState.idle;

    add(RectangleHitbox(size: size * 0.7, position: size * 0.15));
  }

  Future<void> _loadAnimations() async {
    // Idle animation
    final idleSheet = await Flame.images.load(AssetPaths.playerIdle);
    idleAnimation = SpriteAnimation.fromFrameData(
      idleSheet,
      SpriteAnimationData.sequenced(
        amount: GameConstants.playerIdleFrameCount.toInt(),
        stepTime: GameConstants.animationStepTime,
        textureSize: Vector2(
          idleSheet.width / GameConstants.playerIdleFrameCount,
          idleSheet.height.toDouble(),
        ),
      ),
    );

    // Run animation
    final runSheet = await Flame.images.load(AssetPaths.playerRun);
    runAnimation = SpriteAnimation.fromFrameData(
      runSheet,
      SpriteAnimationData.sequenced(
        amount: GameConstants.playerRunFrameCount.toInt(),
        stepTime: GameConstants.animationStepTime,
        textureSize: Vector2(
          runSheet.width / GameConstants.playerRunFrameCount,
          runSheet.height.toDouble(),
        ),
      ),
    );

    // Jump animation
    final jumpSheet = await Flame.images.load(AssetPaths.playerJump);
    jumpAnimation = SpriteAnimation.fromFrameData(
      jumpSheet,
      SpriteAnimationData.sequenced(
        amount: GameConstants.playerJumpFrameCount.toInt(),
        stepTime: GameConstants.animationStepTime,
        textureSize: Vector2(
          jumpSheet.width / GameConstants.playerJumpFrameCount,
          jumpSheet.height.toDouble(),
        ),
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    velocity.x = 0;
    if (moveLeft) {
      velocity.x = -GameConstants.playerSpeed;
      direction = Direction.left;
    }
    if (moveRight) {
      velocity.x = GameConstants.playerSpeed;
      direction = Direction.right;
    }

    if (!isOnGround) {
      velocity.y += GameConstants.gravity * dt;
      velocity.y = velocity.y.clamp(
        -GameConstants.maxFallSpeed,
        GameConstants.maxFallSpeed,
      );
    }

    if (jump && isOnGround) {
      velocity.y = GameConstants.playerJumpForce;
      isOnGround = false;
      jump = false;
    }

    position += velocity * dt;

    _updateAnimationState();

    if (direction == Direction.left) {
      flipHorizontallyAroundCenter();
    } else {
      if (isFlippedHorizontally) {
        flipHorizontallyAroundCenter();
      }
    }

    if (position.y > GameConstants.worldHeight - size.y / 2) {
      position.y = GameConstants.worldHeight - size.y / 2;
      velocity.y = 0;
      isOnGround = true;
    }

    position.x = position.x.clamp(
      size.x / 2,
      GameConstants.worldWidth - size.x / 2,
    );
  }

  void _updateAnimationState() {
    PlayerState newState;

    if (!isOnGround) {
      newState = velocity.y < 0 ? PlayerState.jumping : PlayerState.falling;
    } else if (velocity.x.abs() > 0) {
      newState = PlayerState.running;
    } else {
      newState = PlayerState.idle;
    }

    if (newState != currentState) {
      currentState = newState;
      current = newState;
    }
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    moveLeft =
        keysPressed.contains(LogicalKeyboardKey.arrowLeft) ||
        keysPressed.contains(LogicalKeyboardKey.keyA);
    moveRight =
        keysPressed.contains(LogicalKeyboardKey.arrowRight) ||
        keysPressed.contains(LogicalKeyboardKey.keyD);

    jump =
        keysPressed.contains(LogicalKeyboardKey.space) ||
        keysPressed.contains(LogicalKeyboardKey.arrowUp) ||
        keysPressed.contains(LogicalKeyboardKey.keyW);

    return true;
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    if (other is PlatformComponent) {
      final playerBottom = position.y + size.y / 2;
      final platformTop = other.position.y - other.size.y / 2;

      if (playerBottom <= platformTop + 10 && velocity.y >= 0) {
        position.y = platformTop - size.y / 2;
        velocity.y = 0;
        isOnGround = true;
      }
    }
  }

  @override
  void onCollisionEnd(PositionComponent other) {
    super.onCollisionEnd(other);
    if (other is PlatformComponent) {
      isOnGround = false;
    }
  }
}
