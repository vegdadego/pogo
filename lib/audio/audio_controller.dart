import 'dart:async';

import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:logging/logging.dart';

class AudioController {
  static final Logger _log = Logger('AudioController');

  SoLoud? _soloud;
  SoundHandle? _musicHandle;
  bool _isInitialized = false;
  bool _audioEnabled = false;

  // Asset paths
  static const String _backgroundMusic =
      'assets/music/audio_soloud_step_06_assets_music_looped-song.ogg';
  static const String _winSound = 'assets/sounds/orchestral-win-331233.mp3';
  static const String _gameOverSound = 'assets/sounds/game-over-38511.mp3';

  Future<void> initialize() async {
    try {
      _soloud = SoLoud.instance;
      await _soloud!.init();
      _isInitialized = true;
      _log.info('AudioController initialized successfully');
    } catch (e) {
      _log.severe('Failed to initialize AudioController: $e');
    }
  }

  Future<void> enableAudio() async {
    if (!_isInitialized) {
      await initialize();
    }

    _audioEnabled = true;
    _log.info('Audio enabled successfully');
  }

  void dispose() {
    if (_musicHandle != null) {
      _soloud?.stop(_musicHandle!);
      _musicHandle = null;
    }
    _soloud?.deinit();
    _soloud = null;
    _isInitialized = false;
    _audioEnabled = false;
    _log.info('AudioController disposed');
  }

  Future<void> playSound(String assetKey) async {
    if (!_isInitialized || _soloud == null || !_audioEnabled) {
      _log.warning('AudioController not initialized or audio not enabled');
      return;
    }

    try {
      String assetPath;
      switch (assetKey) {
        case 'win':
          assetPath = _winSound;
          break;
        case 'gameOver':
          assetPath = _gameOverSound;
          break;
        default:
          _log.warning('Unknown sound asset: $assetKey');
          return;
      }

      _log.info('Loading sound: $assetKey');
      final soundSource = await _soloud!.loadAsset(assetPath);

      // Configurar para que se elimine automáticamente cuando termine
      soundSource.allInstancesFinished.first.then((_) {
        _soloud!.disposeSource(soundSource);
        _log.info('Sound source disposed: $assetKey');
      });

      await _soloud!.play(soundSource, volume: 0.8);
      _log.info('Playing sound: $assetKey');
    } catch (e) {
      _log.severe('Failed to play sound $assetKey: $e');
    }
  }

  Future<void> startMusic() async {
    if (!_isInitialized || _soloud == null || !_audioEnabled) {
      _log.warning('AudioController not initialized or audio not enabled');
      return;
    }

    try {
      // Detener música actual si está reproduciéndose
      if (_musicHandle != null) {
        if (_soloud!.getIsValidVoiceHandle(_musicHandle!)) {
          _log.info('Music is already playing. Stopping first.');
          await _soloud!.stop(_musicHandle!);
        }
      }

      _log.info('Loading music');
      final musicSource = await _soloud!.loadAsset(
        _backgroundMusic,
        mode: LoadMode.disk,
      );

      // Configurar para que se elimine automáticamente cuando termine
      musicSource.allInstancesFinished.first.then((_) {
        _soloud!.disposeSource(musicSource);
        _log.info('Music source disposed');
        _musicHandle = null;
      });

      _log.info('Playing music');
      _musicHandle = await _soloud!.play(
        musicSource,
        volume:
            0.6, // Volumen más bajo para que no domine los efectos de sonido
        looping: true,
        // Punto de inicio del bucle (ajustar según el archivo de música)
        loopingStartAt: const Duration(seconds: 25, milliseconds: 43),
      );
    } catch (e) {
      _log.severe('Failed to start background music: $e');
    }
  }

  void fadeOutMusic() {
    if (_musicHandle == null) {
      _log.info('Nothing to fade out');
      return;
    }

    if (!_soloud!.getIsValidVoiceHandle(_musicHandle!)) {
      _log.info('Music handle is not valid');
      return;
    }

    const length = Duration(seconds: 5);
    _soloud!.fadeVolume(_musicHandle!, 0, length);
    _soloud!.scheduleStop(_musicHandle!, length);
    _log.info('Music fade out started');
  }

  void stopMusic() {
    if (_musicHandle != null && _soloud!.getIsValidVoiceHandle(_musicHandle!)) {
      _soloud!.stop(_musicHandle!);
      _musicHandle = null;
      _log.info('Music stopped');
    }
  }

  bool get isAudioEnabled => _audioEnabled;

  void applyFilter() {
    // TODO: Implement audio filter if needed
  }

  void removeFilter() {
    // TODO: Remove audio filter if needed
  }
}
