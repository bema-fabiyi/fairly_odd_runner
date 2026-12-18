import 'dart:async';
import 'package:fairly_odd_runner/src/components/components.dart';
import 'package:fairly_odd_runner/src/config.dart';
import 'package:flame/components.dart';
import 'package:flame/flame.dart';
import 'package:flame/game.dart';
// import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/widgets.dart';

class FairlyOddRunner extends FlameGame with HasCollisionDetection {
  static const double _initialGameSpeed = 1;
  static const double _gameSpeedIncrease = 0.15;
  static const double _maximumGameSpeed = 2.5;
  static const double _baseObstacleSpawnInterval = 4;
  static const int _gameSpeedMilestone = 500;

  FairlyOddRunner() : super(camera: CameraComponent());

  PlayArea playArea = PlayArea();
  OddRunner oddRunner = OddRunner();

  Obstacle mushroom = Obstacle();
  late Timer _enemyTimer;
  double score = 0;
  late TextComponent scoreText;
  double gameSpeed = _initialGameSpeed;
  int _nextGameSpeedMilestone = _gameSpeedMilestone;

  Vector2 get visibleWorldSize {
    if (canvasSize.y <= 0) {
      return Vector2(gameWidth, gameHeight);
    }
    return Vector2(canvasSize.x * gameHeight / canvasSize.y, gameHeight);
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    if (size.x > 0 && size.y > 0) {
      camera.viewfinder.visibleGameSize =
          Vector2(size.x * gameHeight / size.y, gameHeight);
    }
  }

  @override
  Future<void> onLoad() async {
    //  FlameAudio.bgm.initialize();
    // await FlameAudio.audioCache.loadAll(
    //   [
    //     'bgm2.wav',
    //     'collision_sfx.wav',
    //     'jump_sfx.wav',
    //     'sword_hit_sfx.wav',
    //     'sword_slash_sfx.wav',
    //   ],
    // );
    await Flame.device.fullScreen();
    await Flame.device.setLandscape();
    camera.viewfinder.anchor = Anchor.topLeft;
    //  FlameAudio.bgm.play('bgm2.wav');

    world.add(playArea);
    world.add(oddRunner);

    _enemyTimer = Timer(_baseObstacleSpawnInterval, repeat: true, onTick: () {
      world.add(Obstacle());
    });
    _enemyTimer.start();
    final uiScale = canvasSize.y / gameHeight;
    final jumpIcon = await images.load('jumpButton.png');
    final attackIcon = await images.load('attackButton.png');
    final pauseIcon = await images.load('pause.png');

    camera.viewport.add(
      Button(
        position: Vector2(canvasSize.x / 15, canvasSize.y / 2),
        onPressed: () {
          if (!paused) {
            oddRunner.jump();
          }
        },
        buttonSize: 200 * uiScale,
        iconScale: 1.66,
        iconSprite: Sprite(jumpIcon),
      )..priority = 10,
    );

    camera.viewport.add(
      Button(
        position: Vector2(canvasSize.x / 15, 850 * uiScale),
        onPressed: () {
          if (!paused) {
            oddRunner.attack();
          }
        },
        buttonSize: 200 * uiScale,
        iconSprite: Sprite(attackIcon),
      ),
    );

    final pauseButton = Button(
      buttonAnchor: Anchor.topLeft,
      position: Vector2(canvasSize.x / 30, 42 * uiScale),
      buttonSize: 110 * uiScale,
      onPressed: () {
        if (!paused) {
          pauseEngine();
          overlays.add('PauseMenu');
        }
      },
      iconSprite: Sprite(pauseIcon),
    );
    camera.viewport.add(pauseButton);

    scoreText = TextComponent(
      text: score.toString(),
      position: Vector2(canvasSize.x / 2, 42 * uiScale),
      textRenderer: TextPaint(
        style: TextStyle(
          fontSize: 100 * uiScale,
          // fontWeight: FontWeight.bold,
          fontFamily: 'Tiny5',
        ),
      ),
    );
    camera.viewport.add(scoreText);
    super.onLoad();
  }

  @override
  void update(double dt) {
    score += 10 * dt;
    scoreText.text = score.toInt().toString();
    while (score >= _nextGameSpeedMilestone) {
      gameSpeed = (gameSpeed + _gameSpeedIncrease)
          .clamp(_initialGameSpeed, _maximumGameSpeed);
      _nextGameSpeedMilestone += _gameSpeedMilestone;
    }

    final gameDt = dt * gameSpeed;
    _enemyTimer.update(gameDt);
    super.update(gameDt);
  }

  @override
  void lifecycleStateChange(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
        pauseEngine();
        break;
      case AppLifecycleState.resumed:
        resumeEngine();
        break;
      case AppLifecycleState.inactive:
        pauseEngine();

        break;
      case AppLifecycleState.detached:
        pauseEngine();

        break;
      case AppLifecycleState.hidden:
        pauseEngine();

        break;
    }
    super.lifecycleStateChange(state);
  }

  void pauseGame() {}

  void reset() {
    score = 0;
    gameSpeed = _initialGameSpeed;
    _nextGameSpeedMilestone = _gameSpeedMilestone;
    oddRunner.state = RunnerState.running;
    oddRunner.groundY = gameHeight / 1.85;
    oddRunner.position.y = oddRunner.groundY;
    oddRunner.verticalVelocity = 0;
    oddRunner.resetJumpAvailability();
    oddRunner
        .updateAnimation(); // update animation after setting state to running
    _enemyTimer.reset();
    world.children.whereType<Obstacle>().forEach((obstacle) {
      obstacle.removeFromParent();
    });
  }
}
