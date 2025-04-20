
// ignore_for_file: deprecated_member_use

/// sound.dart
///
/// sound handling
library;

import 'package:soundpool/soundpool.dart';

class DummySound {
  Soundpool pool = Soundpool(streamType: StreamType.notification);

  Future<void> doit() async {
<<<<<<< HEAD
    await rootBundle.load('sounds/right1.mp3').then((ByteData soundData) {
      return pool.load(soundData);
    });
=======
>>>>>>> review
  }
}
