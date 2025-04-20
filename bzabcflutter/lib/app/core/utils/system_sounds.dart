import 'dart:io';
import 'dart:math';

import 'package:bzabcflutter/app/core/values/config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:soundpool/soundpool.dart';

class SystemSounds extends GetxService {
  Random random = Random();
  Soundpool? _soundpool;
  final SoundpoolOptions _soundpoolOptions = const SoundpoolOptions();

  List? soundsPositive;
  List? soundsNegative;
  List? soundsInitial;
  int? soundCameraShutterClick;
  int? streamId;

  Future<SystemSounds> init() async {
    _soundpool = Soundpool.fromOptions(options: _soundpoolOptions);

    soundsPositive = [];
    Future.forEach(StaticAssets.soundsPositive, (String soundname) async {
      await rootBundle.load(soundname).then((ByteData data) async {
        soundsPositive!.add(await _soundpool!.load(data));
      });
    });
    soundsNegative = [];
    Future.forEach(StaticAssets.soundsNegative, (String soundname) async {
      await rootBundle.load(soundname).then((ByteData data) async {
        soundsNegative!.add(await _soundpool!.load(data));
      });
    });
    soundsInitial = [];
    await Future.forEach(StaticAssets.soundsInitial, (String soundname) async {
      await rootBundle.load(soundname).then((ByteData data) async {
        soundsInitial!.add(await _soundpool!.load(data));
      });
    });

    await rootBundle
        .load(StaticAssets.cameraShutterClick)
        .then((ByteData data) async {
      soundCameraShutterClick = await _soundpool!.load(data);
    });

    return this;
  }

  void playPositive() {
    if (kDebugMode) {
      print(random.nextInt(soundsPositive!.length));
    }
    if (kDebugMode) {
      print(soundsPositive!.length);
    }
    if (soundsPositive != null && soundsPositive!.isNotEmpty) {
      _soundpool!.play(soundsPositive![random.nextInt(soundsPositive!.length)]);
    }
  }

  void playNegative() {
    if (soundsPositive != null && soundsNegative!.isNotEmpty) {
      _soundpool!.play(soundsNegative![random.nextInt(soundsNegative!.length)]);
    }
  }

  void playInitial() {
    if (soundsInitial != null && soundsInitial!.isNotEmpty) {
      _soundpool!.play(soundsInitial!.first);
    }
  }

  void playCameraClick() {
    if (soundCameraShutterClick != null) {
      _soundpool!.play(soundCameraShutterClick!);
    }
  }

  void stopSoundAndRelease() {
    _soundpool!.release();
    init();
  }

  Future<void> stopSound() async {
    if (streamId != null) {
      _soundpool?.stop(streamId!);
      streamId = null;
    }
  }

  @override
  void onClose() {
    if (_soundpool != null) {
      _soundpool!.dispose();
    }

    super.onClose();
  }

  void playFileOnce(String filename) async {
    File file = File(filename);
    var bytes = file.readAsBytesSync().buffer.asByteData();
    final soundId = await _soundpool!.load(bytes);
    streamId = await _soundpool!.play(soundId);
  }
}
