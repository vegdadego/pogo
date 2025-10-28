import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

import '../brick_breaker.dart';
import '../config.dart';
import 'bat.dart';

class ControlButton extends RectangleComponent
    with TapCallbacks, HasGameReference<BrickBreaker> {
  ControlButton({
    required this.direction,
    required super.position,
    required super.size,
  }) : super(
         anchor: Anchor.center,
         paint: Paint()
           ..color = const Color(0xffe74c3c)
           ..style = PaintingStyle.fill,
       );

  final String direction; // 'left' or 'right'
  bool _isPressed = false;
  TimerComponent? _holdTimer;

  @override
  Future<void> onLoad() async {
    super.onLoad();
    add(RectangleHitbox());
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    // Dibujar el botón con estilo Nintendo DS
    final rect = RRect.fromRectAndRadius(
      Offset.zero & size.toSize(),
      const Radius.circular(12),
    );

    // Color sólido rojo como en la imagen
    final paint = Paint()
      ..color = _isPressed ? const Color(0xffc0392b) : const Color(0xffe74c3c)
      ..style = PaintingStyle.fill;

    canvas.drawRRect(rect, paint);

    // Agregar borde para mejor definición
    final borderPaint = Paint()
      ..color = _isPressed ? const Color(0xffa93226) : const Color(0xffd63031)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    canvas.drawRRect(rect, borderPaint);

    // Dibujar la flecha en estilo Nintendo DS
    final iconPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final center = size / 2;
    final arrowWidth = size.x * 0.4;
    final arrowHeight = size.y * 0.3;

    if (direction == 'left') {
      // Flecha izquierda estilo DS
      final path = Path();
      // Lado derecho recto
      path.moveTo(center.x + arrowWidth / 2, center.y - arrowHeight / 2);
      path.lineTo(center.x + arrowWidth / 2, center.y + arrowHeight / 2);
      // Lado izquierdo con punta
      path.lineTo(center.x - arrowWidth / 2, center.y);
      path.close();
      canvas.drawPath(path, iconPaint);
    } else {
      // Flecha derecha estilo DS
      final path = Path();
      // Lado izquierdo recto
      path.moveTo(center.x - arrowWidth / 2, center.y - arrowHeight / 2);
      path.lineTo(center.x - arrowWidth / 2, center.y + arrowHeight / 2);
      // Lado derecho con punta
      path.lineTo(center.x + arrowWidth / 2, center.y);
      path.close();
      canvas.drawPath(path, iconPaint);
    }
  }

  void _moveBat() {
    final bat = game.world.children.query<Bat>().firstOrNull;
    if (bat != null) {
      if (direction == 'left') {
        bat.moveBy(-batStep);
      } else {
        bat.moveBy(batStep);
      }
    }
  }

  @override
  bool onTapDown(TapDownEvent event) {
    _isPressed = true;

    // Movimiento inmediato
    _moveBat();

    // Configurar timer para movimiento continuo
    _holdTimer = TimerComponent(
      period: 0.1,
      repeat: true,
      onTick: () {
        if (_isPressed) {
          _moveBat();
        }
      },
    );
    add(_holdTimer!);

    return true;
  }

  @override
  bool onTapUp(TapUpEvent event) {
    _isPressed = false;
    _holdTimer?.removeFromParent();
    _holdTimer = null;
    return true;
  }

  @override
  bool onTapCancel(TapCancelEvent event) {
    _isPressed = false;
    _holdTimer?.removeFromParent();
    _holdTimer = null;
    return true;
  }

  @override
  void onRemove() {
    _holdTimer?.removeFromParent();
    super.onRemove();
  }
}
