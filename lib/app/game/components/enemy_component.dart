import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/flame.dart';
import '../constants/game_constants.dart';
import 'player_component.dart';

/// Enemy Component dengan AI patrol
class EnemyComponent extends SpriteAnimationGroupComponent
    with HasGameRef, CollisionCallbacks {
  EnemyComponent({
    required Vector2 position,
    required this.patrolLeft,
    required this.patrolRight,
  }) : super(
         position: position,
         size: Vector2.all(GameConstants.tileSize * 0.8),
         anchor: Anchor.center,
       );

  final double patrolLeft;
  final double patrolRight;
  double velocityX = GameConstants.enemySpeed;
  bool movingRight = true;

  late final SpriteAnimation walkAnimation;
  late final SpriteAnimation idleAnimation;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    await _loadAnimations();

    animations = {'walk': walkAnimation, 'idle': idleAnimation};

    current = 'walk';

    // Add hitbox
    add(RectangleHitbox(size: size * 0.8, position: size * 0.1));
  }

  Future<void> _loadAnimations() async {
    // Walk animation
    final walkSheet = await Flame.images.load(AssetPaths.enemyWalk);
    walkAnimation = SpriteAnimation.fromFrameData(
      walkSheet,
      SpriteAnimationData.sequenced(
        amount: GameConstants.enemyWalkFrameCount.toInt(),
        stepTime: GameConstants.animationStepTime,
        textureSize: Vector2(
          walkSheet.width / GameConstants.enemyWalkFrameCount,
          walkSheet.height.toDouble(),
        ),
      ),
    );

    // Idle animation
    final idleSheet = await Flame.images.load(AssetPaths.enemyIdle);
    idleAnimation = SpriteAnimation.fromFrameData(
      idleSheet,
      SpriteAnimationData.sequenced(
        amount: GameConstants.enemyIdleFrameCount.toInt(),
        stepTime: GameConstants.animationStepTime * 2,
        textureSize: Vector2(
          idleSheet.width / GameConstants.enemyIdleFrameCount,
          idleSheet.height.toDouble(),
        ),
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Patrol movement
    position.x += velocityX * dt;

    // Check patrol boundaries and reverse direction
    if (position.x >= patrolRight) {
      position.x = patrolRight;
      velocityX = -GameConstants.enemySpeed;
      movingRight = false;
      flipHorizontallyAroundCenter();
    } else if (position.x <= patrolLeft) {
      position.x = patrolLeft;
      velocityX = GameConstants.enemySpeed;
      movingRight = true;
      if (isFlippedHorizontally) {
        flipHorizontallyAroundCenter();
      }
    }
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    if (other is PlayerComponent) {
      // Cek apakah player melompat di atas enemy
      final playerBottom = other.position.y + other.size.y / 2;
      final enemyTop = position.y - size.y / 2;

      if (playerBottom <= enemyTop + 15 && other.velocity.y > 0) {
        // Player menginjak enemy - enemy mati
        removeFromParent();
        other.velocity.y = GameConstants.playerJumpForce * 0.5; // Bounce effect
      } else {
        // Player kena damage - game over atau reset
        _handlePlayerHit(other);
      }
    }
  }

  void _handlePlayerHit(PlayerComponent player) {
    // Reset player position ke awal
    player.position = Vector2(100, 100);
    player.velocity = Vector2.zero();
  }
}
