import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../config.dart';
import 'control_button.dart';

class ControlSection extends RectangleComponent {
  ControlSection({
    required this.isLeft,
    required super.position,
    required super.size,
  }) : super(
         paint: Paint()
           ..color = const Color(0xff000000)
           ..style = PaintingStyle.fill,
       );

  final bool isLeft;

  @override
  Future<void> onLoad() async {
    super.onLoad();

    // Agregar botón centrado en la sección
    final buttonSize = Vector2(mobileButtonSize, mobileButtonSize * 0.8);
    final centerX = size.x / 2;
    final centerY = size.y / 2;

    add(
      ControlButton(
        direction: isLeft ? 'left' : 'right',
        position: Vector2(centerX, centerY),
        size: buttonSize,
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

    // Dibujar borde de la sección
    final borderPaint = Paint()
      ..color = const Color(0xff333333)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    canvas.drawRect(rect, borderPaint);
  }
}
