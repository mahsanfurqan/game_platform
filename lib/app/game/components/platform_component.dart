import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import '../constants/game_constants.dart';

/// Platform/Ground Component menggunakan tile sprite
class PlatformComponent extends SpriteComponent
    with HasGameRef, CollisionCallbacks {
  PlatformComponent({required Vector2 position, required Vector2 size})
    : super(position: position, size: size, anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Load tile sprite
    sprite = await Sprite.load(AssetPaths.groundTile);

    // Add hitbox
    add(RectangleHitbox());
  }
}
