import 'package:flame/components.dart';
import '../constants/game_constants.dart';
import '../components/platform_component.dart';
import '../components/enemy_component.dart';
import '../components/collectible_component.dart';

/// Level builder untuk membuat level game
class LevelBuilder {
  /// Membuat level 1
  static List<Component> buildLevel1() {
    final components = <Component>[];

    // Ground platforms
    _addGroundPlatforms(components);

    // Floating platforms
    _addFloatingPlatforms(components);

    // Enemies
    _addEnemies(components);

    // Collectibles
    _addCollectibles(components);

    return components;
  }

  static void _addGroundPlatforms(List<Component> components) {
    final tileSize = GameConstants.tileSize;
    final groundY = GameConstants.worldHeight - tileSize / 2;

    // Ground sepanjang level
    for (double x = 0; x < GameConstants.worldWidth; x += tileSize) {
      components.add(
        PlatformComponent(
          position: Vector2(x + tileSize / 2, groundY),
          size: Vector2(tileSize, tileSize),
        ),
      );
    }
  }

  static void _addFloatingPlatforms(List<Component> components) {
    final tileSize = GameConstants.tileSize;

    // Platform 1 - kiri bawah
    for (int i = 0; i < 3; i++) {
      components.add(
        PlatformComponent(
          position: Vector2(300 + i * tileSize, 500),
          size: Vector2(tileSize, tileSize),
        ),
      );
    }

    // Platform 2 - tengah atas
    for (int i = 0; i < 4; i++) {
      components.add(
        PlatformComponent(
          position: Vector2(600 + i * tileSize, 350),
          size: Vector2(tileSize, tileSize),
        ),
      );
    }

    // Platform 3 - kanan tengah
    for (int i = 0; i < 3; i++) {
      components.add(
        PlatformComponent(
          position: Vector2(1000 + i * tileSize, 450),
          size: Vector2(tileSize, tileSize),
        ),
      );
    }

    // Platform 4 - area tengah
    for (int i = 0; i < 5; i++) {
      components.add(
        PlatformComponent(
          position: Vector2(1400 + i * tileSize, 400),
          size: Vector2(tileSize, tileSize),
        ),
      );
    }

    // Platform 5 - tinggi
    for (int i = 0; i < 3; i++) {
      components.add(
        PlatformComponent(
          position: Vector2(1800 + i * tileSize, 250),
          size: Vector2(tileSize, tileSize),
        ),
      );
    }

    // Platform 6 - area akhir
    for (int i = 0; i < 6; i++) {
      components.add(
        PlatformComponent(
          position: Vector2(2200 + i * tileSize, 500),
          size: Vector2(tileSize, tileSize),
        ),
      );
    }

    // Platform 7 - final platform
    for (int i = 0; i < 4; i++) {
      components.add(
        PlatformComponent(
          position: Vector2(2700 + i * tileSize, 350),
          size: Vector2(tileSize, tileSize),
        ),
      );
    }
  }

  static void _addEnemies(List<Component> components) {
    // Enemy 1 - patrol di platform pertama
    components.add(
      EnemyComponent(
        position: Vector2(400, 450),
        patrolLeft: 300,
        patrolRight: 500,
      ),
    );

    // Enemy 2 - patrol di platform tengah
    components.add(
      EnemyComponent(
        position: Vector2(700, 300),
        patrolLeft: 600,
        patrolRight: 850,
      ),
    );

    // Enemy 3 - patrol di ground
    components.add(
      EnemyComponent(
        position: Vector2(1200, 700),
        patrolLeft: 1100,
        patrolRight: 1400,
      ),
    );

    // Enemy 4 - patrol di platform tinggi
    components.add(
      EnemyComponent(
        position: Vector2(1900, 200),
        patrolLeft: 1800,
        patrolRight: 2050,
      ),
    );

    // Enemy 5 - patrol di area akhir
    components.add(
      EnemyComponent(
        position: Vector2(2400, 450),
        patrolLeft: 2200,
        patrolRight: 2700,
      ),
    );
  }

  static void _addCollectibles(List<Component> components) {
    // Coins di sepanjang level
    final coinPositions = [
      Vector2(250, 650),
      Vector2(350, 450),
      Vector2(450, 450),
      Vector2(650, 300),
      Vector2(750, 300),
      Vector2(1100, 400),
      Vector2(1200, 400),
      Vector2(1500, 350),
      Vector2(1600, 350),
      Vector2(1700, 350),
      Vector2(1900, 200),
      Vector2(2300, 450),
      Vector2(2400, 450),
      Vector2(2500, 450),
      Vector2(2800, 300),
    ];

    for (final pos in coinPositions) {
      components.add(CoinComponent(position: pos));
    }

    // Gems di posisi strategis (nilai lebih tinggi)
    final gemPositions = [
      Vector2(700, 250),
      Vector2(1600, 300),
      Vector2(2000, 150),
      Vector2(2850, 250),
    ];

    for (final pos in gemPositions) {
      components.add(GemComponent(position: pos));
    }
  }
}
