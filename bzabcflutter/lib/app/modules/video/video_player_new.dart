
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerNew extends StatefulWidget {
  const VideoPlayerNew({super.key});

  @override
  _VideoPlayerNewState createState() => _VideoPlayerNewState();
}

class _VideoPlayerNewState extends State<VideoPlayerNew> {
  VideoPlayerController? _controller;
<<<<<<< HEAD
  bool _disposed = true;
  Duration? _duration;

  // ignore: prefer_typing_uninitialized_variables
=======

>>>>>>> review



  String convertTwo(int value) {
    return value < 10 ? "0$value" : "$value";
  }



  @override
  void dispose() {
    _controller?.pause();
    _controller?.dispose();
    _controller = null;

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
