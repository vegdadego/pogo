import 'dart:async';
import 'dart:math' as math;

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../audio/audio_controller.dart';
import 'components/components.dart';
import 'config.dart';
import 'records_manager.dart';

enum PlayState { welcome, playing, gameOver, won } // Add this enumeration

class BrickBreaker extends FlameGame
    with HasCollisionDetection, KeyboardEvents {
  // Modify this line
  BrickBreaker()
    : super(
        camera: CameraComponent.withFixedResolution(
          width: gameWidth,
          height: gameHeight,
        ),
      );

  final ValueNotifier<int> score = ValueNotifier(0); // Add this line
  final ValueNotifier<bool> isNewRecord = ValueNotifier(false); // Add this line
  final ValueNotifier<int> recordPosition = ValueNotifier(0); // Add this line
  final rand = math.Random();
  final AudioController audioController = AudioController();
  double get width => size.x;
  double get height => size.y;

  late PlayState _playState; // Add from here...
  PlayState get playState => _playState;
  set playState(PlayState playState) {
    _playState = playState;
    switch (playState) {
      case PlayState.welcome:
        audioController.stopMusic();
        overlays.add(playState.name);
      case PlayState.gameOver:
        audioController.stopMusic();
        audioController.playSound('gameOver');
        overlays.add(playState.name);
      case PlayState.won:
        audioController.stopMusic();
        audioController.playSound('win');
        overlays.add(playState.name);
      case PlayState.playing:
        audioController.startMusic();
        overlays.remove(PlayState.welcome.name);
        overlays.remove(PlayState.gameOver.name);
        overlays.remove(PlayState.won.name);
    }
  } // To here.

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();

    // Initialize audio controller
    await audioController.initialize();
    await audioController.enableAudio();

    camera.viewfinder.anchor = Anchor.topLeft;

    world.add(PlayArea());

    world.add(ControlZone()); // Add control zone

    playState = PlayState.welcome; // Add from here...
  }

  void startGame() {
    if (playState == PlayState.playing) return;

    world.removeAll(world.children.query<Ball>());
    world.removeAll(world.children.query<Bat>());
    world.removeAll(world.children.query<Brick>());

    playState = PlayState.playing; // To here.
    score.value = 0; // Add this line
    _resetRecordFlags(); // Reset record flags

    world.add(
      Ball(
        difficultyModifier: difficultyModifier,
        radius: ballRadius,
        position: size / 2,
        velocity: Vector2(
          (rand.nextDouble() - 0.5) * width,
          height * 0.2,
        ).normalized()..scale(height / 4),
      ),
    );

    world.add(
      Bat(
        size: Vector2(batWidth, batHeight),
        cornerRadius: const Radius.circular(ballRadius / 2),
        position: Vector2(
          width / 2,
          playAreaHeight * 0.9,
        ), // Position bat in play area
      ),
    );

    world.addAll([
      // Drop the await
      for (var i = 0; i < brickColors.length; i++)
        for (var j = 1; j <= 5; j++)
          Brick(
            position: Vector2(
              (i + 0.5) * brickWidth + (i + 1) * brickGutter,
              (j + 2.0) * brickHeight + j * brickGutter,
            ),
            color: brickColors[i],
          ),
    ]);
  } // Drop the debugMode

  // Método público para iniciar el juego desde fuera
  void handleTap() {
    if (playState == PlayState.welcome ||
        playState == PlayState.gameOver ||
        playState == PlayState.won) {
      startGame();
    }
  }

  @override
  KeyEventResult onKeyEvent(
    KeyEvent event,
    Set<LogicalKeyboardKey> keysPressed,
  ) {
    super.onKeyEvent(event, keysPressed);
    switch (event.logicalKey) {
      case LogicalKeyboardKey.arrowLeft:
        world.children.query<Bat>().first.moveBy(-batStep);
      case LogicalKeyboardKey.arrowRight:
        world.children.query<Bat>().first.moveBy(batStep);
      case LogicalKeyboardKey.space: // Add from here...
      case LogicalKeyboardKey.enter:
        startGame(); // To here.
    }
    return KeyEventResult.handled;
  }

  @override
  Color backgroundColor() => const Color(0xfff2e8cf); // Add this override

  // Métodos para manejar récords
  Future<void> checkAndSaveRecord() async {
    final currentScore = score.value;
    final isRecord = await RecordsManager.isNewRecord(currentScore);

    if (isRecord) {
      await RecordsManager.saveRecord(currentScore);
      final position = await RecordsManager.getRecordPosition(currentScore);

      isNewRecord.value = true;
      recordPosition.value = position;
    } else {
      isNewRecord.value = false;
      recordPosition.value = 0;
    }
  }

  Future<void> _resetRecordFlags() async {
    isNewRecord.value = false;
    recordPosition.value = 0;
  }

  @override
  void onRemove() {
    audioController.dispose();
    super.onRemove();
  }
}
