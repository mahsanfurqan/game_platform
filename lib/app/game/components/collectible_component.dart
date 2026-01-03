import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import '../constants/game_constants.dart';
import 'player_component.dart';

/// Base class untuk collectibles
abstract class CollectibleComponent extends SpriteComponent
    with HasGameRef, CollisionCallbacks {
  CollectibleComponent({required Vector2 position, required this.value})
    : super(position: position, size: Vector2.all(32), anchor: Anchor.center);

  final int value;
  bool collected = false;

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    if (other is PlayerComponent && !collected) {
      collected = true;
      onCollected(other);
      removeFromParent();
    }
  }

  void onCollected(PlayerComponent player);
}

/// Coin collectible
class CoinComponent extends CollectibleComponent {
  CoinComponent({required super.position})
    : super(value: GameConstants.coinValue);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    sprite = await Sprite.load(AssetPaths.coin);
    add(RectangleHitbox());
  }

  @override
  void onCollected(PlayerComponent player) {
    // Tambahkan score di game world
    // Score akan dihandle oleh game world
  }
}

/// Gem collectible (nilai lebih tinggi)
class GemComponent extends CollectibleComponent {
  GemComponent({required super.position})
    : super(value: GameConstants.gemValue);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    sprite = await Sprite.load(AssetPaths.gem);
    add(RectangleHitbox());

    // Tambahkan efek floating
    add(
      MoveEffect.by(
        Vector2(0, -10),
        EffectController(duration: 1.0, alternate: true, infinite: true),
      ),
    );
  }

  @override
  void onCollected(PlayerComponent player) {
    // Tambahkan score di game world
  }
}
