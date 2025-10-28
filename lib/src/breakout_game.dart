import 'package:flame/game.dart';
import 'components/play_area.dart';

class BreakoutGame extends FlameGame {
  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Agregar el área de juego
    add(PlayArea());
  }
}
