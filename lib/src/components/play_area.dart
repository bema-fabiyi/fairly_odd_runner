import 'dart:async';

import 'package:fairly_odd_runner/src/fairly_odd_runner.dart';
import 'package:flame/components.dart';
import 'package:flame/parallax.dart';

class PlayArea extends ParallaxComponent<FairlyOddRunner> {
  PlayArea() {
    isFullscreen = false;
  }

  @override
  Future<void> onLoad() async {
    size.setFrom(game.visibleWorldSize);
    parallax = await game.loadParallax(
      [
        ParallaxImageData('clouds_1.png'),
        ParallaxImageData('clouds_2.png'),
        ParallaxImageData('sky.png'),
        ParallaxImageData('plant.png'),
        ParallaxImageData('rocks.png'),
        ParallaxImageData('ground_1.png'),
        ParallaxImageData('ground_2.png'),
        ParallaxImageData('ground_3.png'),
        ParallaxImageData('ground.png'),
      ],
      fill: LayerFill.none,
      baseVelocity: Vector2(5, 0),
      velocityMultiplierDelta: Vector2(1.8, 1.0),
    );
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    if (size.y <= 0) {
      return;
    }
    this.size.setFrom(game.visibleWorldSize);
    parallax?.resize(this.size);
  }
}
