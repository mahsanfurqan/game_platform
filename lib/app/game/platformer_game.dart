import 'dart:ui';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'components/player_component.dart';
import 'components/hud_component.dart';
import 'components/collectible_component.dart';
import 'components/background_component.dart';
import 'world/level_builder.dart';
import 'constants/game_constants.dart';

/// Main Platformer Game Class
class PlatformerGame extends FlameGame
    with HasKeyboardHandlerComponents, HasCollisionDetection {
  late PlayerComponent player;
  late HudComponent hud;
  late CameraComponent cameraComponent;

  @override
  Color backgroundColor() => const Color(0xFF87CEEB);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Setup camera
    cameraComponent = CameraComponent.withFixedResolution(
      world: world,
      width: 800,
      height: 600,
    );
    cameraComponent.viewfinder.anchor = Anchor.topLeft;

    addAll([cameraComponent, world]);

    // Add background
    world.add(BackgroundComponent());

    // Build level
    final levelComponents = LevelBuilder.buildLevel1();
    world.addAll(levelComponents);

    // Add player
    player = PlayerComponent(position: Vector2(100, 100));
    world.add(player);

    // Setup camera to follow player
    cameraComponent.follow(player);

    // Add HUD (fixed to camera viewport)
    hud = HudComponent();
    cameraComponent.viewport.add(hud);

    // Listen to collectible collection
    _setupCollectibleListener();
  }

  void _setupCollectibleListener() {
    // Check for collected items every frame
    world.children.register<CollectibleComponent>();
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Update score when collectibles are collected
    for (final component in world.children.query<CollectibleComponent>()) {
      if (component.collected) {
        hud.addScore(component.value);
      }
    }
  }
}
