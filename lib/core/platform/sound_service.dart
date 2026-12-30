import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';

enum GameSound {
  tap('tap'),
  card('card'),
  coinIn('coin_in'),
  coinOut('coin_out'),
  stamp('stamp'),
  night('night'),
  goal('goal'),
  payday('payday'),
  alert('alert'),
  horn('horn');

  const GameSound(this.fileName);

  final String fileName;

  String get assetPath => 'audio/$fileName.wav';
}

abstract interface class SoundPlayer {
  void play(GameSound sound);
}

class SilentSoundPlayer implements SoundPlayer {
  const SilentSoundPlayer();

  @override
  void play(GameSound sound) {}
}

class SoundService implements SoundPlayer {
  final _players = <GameSound, AudioPlayer>{};

  @override
  void play(GameSound sound) => unawaited(_play(sound));

  Future<void> dispose() async {
    await Future.wait(_players.values.map((player) => player.dispose()));
    _players.clear();
  }

  Future<void> _play(GameSound sound) async {
    try {
      final player = _players[sound] ??= await _preparedPlayer();
      await player.stop();
      await player.play(AssetSource(sound.assetPath));
    } on PlatformException {
      return;
    } on AudioPlayerException {
      return;
    }
  }

  Future<AudioPlayer> _preparedPlayer() async {
    final player = AudioPlayer();
    await player.setReleaseMode(ReleaseMode.stop);
    await player.setAudioContext(
      AudioContextConfig(focus: AudioContextConfigFocus.mixWithOthers).build(),
    );
    return player;
  }
}
