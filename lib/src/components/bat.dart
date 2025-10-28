import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

import '../brick_breaker.dart';
import '../config.dart';
import 'ball.dart';

class Bat extends PositionComponent
    with DragCallbacks, HasGameReference<BrickBreaker>, CollisionCallbacks {
  Bat({
    required this.cornerRadius,
    required super.position,
    required super.size,
  }) : super(anchor: Anchor.center, children: [RectangleHitbox()]);

  final Radius cornerRadius;
  bool _isDragging = false;

  final _paint = Paint()
    ..color = const Color(0xff1e6091)
    ..style = PaintingStyle.fill;

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size.toSize(), cornerRadius),
      _paint,
    );
  }

  @override
  void onDragStart(DragStartEvent event) {
    super.onDragStart(event);
    // Solo permitir arrastre si el evento está en la zona de control
    _isDragging = event.localPosition.y >= playAreaHeight;
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    super.onDragUpdate(event);
    // Solo permitir movimiento si estamos arrastrando desde la zona de control
    if (_isDragging) {
      position.x = (position.x + event.localDelta.x).clamp(0, game.width);
    }
  }

  @override
  void onDragEnd(DragEndEvent event) {
    super.onDragEnd(event);
    _isDragging = false;
  }

  void moveBy(double dx) {
    add(
      MoveToEffect(
        Vector2((position.x + dx).clamp(0, game.width), position.y),
        EffectController(duration: 0.1),
      ),
    );
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);

    // Rebotar la pelota hacia arriba con efecto de dirección
    if (other is Ball) {
      other.velocity.y = -other.velocity.y;
      other.velocity.x =
          other.velocity.x +
          (other.position.x - position.x) / size.x * game.width * 0.3;
    }
  }
}
