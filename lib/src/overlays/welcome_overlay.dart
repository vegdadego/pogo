import 'package:flutter/material.dart';

class WelcomeOverlay extends StatelessWidget {
  const WelcomeOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black54,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xff1a1a2e),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xff4a90e2), width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'BREAKOUT',
                style: TextStyle(
                  color: Color(0xff4a90e2),
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Rompe todos los ladrillos\npara ganar el juego',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'CONTROLES:',
                style: TextStyle(
                  color: Color(0xff4a90e2),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                '• Usa los botones rojos para mover el bate\n• Mantén presionado para movimiento continuo\n• Usa las flechas del teclado\n• Presiona ESPACIO o ENTER para iniciar',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  // El juego se iniciará automáticamente al tocar la pantalla
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff4a90e2),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text(
                  'TOCA PARA INICIAR',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
