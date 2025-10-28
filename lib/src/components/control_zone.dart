import 'dart:async';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../config.dart';
import 'control_section.dart';

class ControlZone extends RectangleComponent {
  ControlZone() : super() {
    paint = Paint()
      ..color = const Color(0xff000000)
      ..style = PaintingStyle.fill;
  }

  @override
  Future<void> onLoad() async {
    super.onLoad();
    size = Vector2(gameWidth, controlZoneHeight);
    position = Vector2(0, playAreaHeight);

    // Crear sección izquierda
    add(
      ControlSection(
        isLeft: true,
        position: Vector2(0, 0),
        size: Vector2(controlSectionWidth, controlZoneHeight),
      ),
    );

    // Crear sección derecha
    add(
      ControlSection(
        isLeft: false,
        position: Vector2(controlSectionWidth, 0),
        size: Vector2(controlSectionWidth, controlZoneHeight),
      ),
    );
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    // Dibujar fondo negro sólido
    final rect = Offset.zero & size.toSize();
    final paint = Paint()
      ..color = const Color(0xff000000)
      ..style = PaintingStyle.fill;
    canvas.drawRect(rect, paint);

    // Dibujar línea divisoria vertical en el centro
    final borderPaint = Paint()
      ..color = const Color(0xff444444)
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(size.x / 2, 0),
      Offset(size.x / 2, size.y),
      borderPaint,
    );
  }
}
