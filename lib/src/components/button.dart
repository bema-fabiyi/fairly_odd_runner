import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/foundation.dart';

class Button extends PositionComponent with TapCallbacks {
  late SpriteComponent _icon;
  final VoidCallback onPressed;
  final double? buttonSize;
  final Anchor? buttonAnchor;
  final double iconScale;

  Button({
    this.buttonAnchor,
    super.position,
    required Sprite iconSprite,
    required this.onPressed,
    this.buttonSize,
    this.iconScale = 1,
  })  : assert(iconScale > 0),
        super(
          size: Vector2.all(buttonSize ?? 200),
          anchor: buttonAnchor ?? Anchor.center,
        ) {
    final iconAspectRatio = iconSprite.srcSize.x / iconSprite.srcSize.y;
    final iconSize = (iconAspectRatio >= 1
            ? Vector2(size.y * iconAspectRatio, size.y)
            : Vector2(size.x, size.x / iconAspectRatio)) *
        iconScale;
    _icon = SpriteComponent(
      sprite: iconSprite,
      size: iconSize,
      position: (size - iconSize) / 2,
    );

    add(_icon);
  }

  @override
  void onTapDown(TapDownEvent event) {
    onPressed();
  }
}
