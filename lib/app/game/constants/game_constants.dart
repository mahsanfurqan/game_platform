/// Game Constants
/// Berisi semua konstanta yang digunakan di game
class GameConstants {
  // Ukuran tile
  static const double tileSize = 64.0;

  // Player constants
  static const double playerSpeed = 200.0;
  static const double playerJumpForce = -500.0;
  static const double gravity = 1000.0;
  static const double maxFallSpeed = 500.0;

  // Enemy constants
  static const double enemySpeed = 80.0;
  static const double enemyPatrolDistance = 150.0;

  // Collectible values
  static const int coinValue = 10;
  static const int gemValue = 50;

  // Animation
  static const double playerIdleFrameCount = 4.0;
  static const double playerRunFrameCount = 6.0;
  static const double playerJumpFrameCount = 4.0;
  static const double enemyWalkFrameCount = 4.0;
  static const double enemyIdleFrameCount = 2.0;
  static const double animationStepTime = 0.1;

  // Camera
  static const double cameraFollowSpeed = 5.0;

  // World
  static const double worldWidth = 3000.0;
  static const double worldHeight = 800.0;
}

/// Asset Paths
class AssetPaths {
  // Player sprites
  static const String playerIdle = 'player/player_idle.png';
  static const String playerRun = 'player/player_run.png';
  static const String playerJump = 'player/player_jump.png';

  // Enemy sprites
  static const String enemyWalk = 'enemies/enemy_walk.png';
  static const String enemyIdle = 'enemies/enemy_idle.png';

  // Tiles
  static const String groundTile = 'tiles/tile_01.png';

  // Backgrounds
  static const String bgLayer1 = 'backgrounds/bg_layer_1.png';
  static const String bgLayer2 = 'backgrounds/bg_layer_2.png';

  // Collectibles
  static const String coin = 'collectibles/coin.png';
  static const String gem = 'collectibles/gem.png';
}
