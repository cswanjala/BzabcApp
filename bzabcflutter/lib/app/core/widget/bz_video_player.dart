
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class BzVideoPlayer extends StatefulWidget {
  final String videoFile;
  final Function onVideoEnd;
  final Function onInit;

  const BzVideoPlayer({
    super.key,
    required this.videoFile,
    required this.onVideoEnd,
    required this.onInit,
  });

  @override
  _BzVideoPlayerState createState() => _BzVideoPlayerState();
}

class _BzVideoPlayerState extends State<BzVideoPlayer> {
  late VideoPlayerController _controller;
  late bool _isPlaying;
  late bool _fullScreen;
  Duration? _duration;
  Duration? _position;
  double _progress = 0.0;

<<<<<<< HEAD
  var _onUpdateControllerTime = 0;

  _onControllerUpdate() async {
    // _onUpdateControllerTime = 0;
    final now = DateTime.now().millisecondsSinceEpoch;
=======
  @override
  void initState() {
    super.initState();
    _isPlaying = true;
    _fullScreen = false;
    _controller = VideoPlayerController.network(
      widget.videoFile,
      videoPlayerOptions: VideoPlayerOptions(
        mixWithOthers: true,
      ),
    )..initialize().then((_) {
      setState(() {});
      widget.onInit();
      _controller.play(); // Auto-play the video when initialized
    });
    _controller.addListener(_onControllerUpdate);
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerUpdate);
    _controller.dispose();
    super.dispose();
  }
>>>>>>> review

  void _onControllerUpdate() async {
    if (_controller.value.isInitialized) {
      final duration = _controller.value.duration;
      final position = await _controller.position;
      if (duration == position) {
        widget.onVideoEnd();
      }
      if (mounted) {
        setState(() {
          _duration = duration;
          _position = position;
          _progress = (position!.inMilliseconds / duration.inMilliseconds);
          _isPlaying = _controller.value.isPlaying;
        });
      }
    }
  }

  Widget _playView(BuildContext context) {
    if (_controller.value.isInitialized) {
      return AspectRatio(
        aspectRatio: _fullScreen ? 16 / 9 : _controller.value.aspectRatio,
        child: VideoPlayer(_controller),
      );
    } else {
      return const AspectRatio(
        aspectRatio: 16 / 9,
        child: Center(
          child: Text(
            "Preparing...",
            style: TextStyle(fontSize: 20, color: Colors.white60),
          ),
        ),
      );
    }
  }

  String _formatTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  Widget _controlView(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Slider(
          value: _progress * 100,
          min: 0,
          max: 100,
          onChanged: (value) {
            setState(() {
              _progress = value / 100;
              final newPosition = (_progress * _duration!.inMilliseconds).round();
              _controller.seekTo(Duration(milliseconds: newPosition));
            });
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              onPressed: () async {
                // Rewind logic
              },
              icon: const Icon(Icons.fast_rewind),
            ),
            IconButton(
              onPressed: () async {
                setState(() {
                  if (_isPlaying) {
                    _isPlaying = false;
                    _controller.pause();
                  } else {
                    _isPlaying = true;
                    _controller.play();
                  }
                });
              },
              icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
            ),
            IconButton(
              onPressed: () async {
                // Fast forward logic
              },
              icon: const Icon(Icons.fast_forward),
            ),
            IconButton(
              onPressed: () async {
                setState(() {
                  _fullScreen = !_fullScreen;
                });
              },
              icon: Icon(_fullScreen ? Icons.fullscreen_exit : Icons.fullscreen),
            ),
            Text(
              _formatTime(_duration! - _position!),
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ],
    );
  }

<<<<<<< HEAD

  @override
  void dispose() {
    // ignore: invalid_use_of_protected_member
    if (_controller?.hasListeners ?? false) {}

    _controller?.pause();
    _controller?.dispose();

    _controller = null;

    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(
      widget.videoFile,
      videoPlayerOptions: VideoPlayerOptions(
        mixWithOthers: true,
      ),
    )..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
        if (mounted) {
          setState(() {});
        }

        widget.onInit();
      });
    _controller?.play();
    _controller?.addListener(_onControllerUpdate);
  }

=======
>>>>>>> review
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: InkWell(
              onTap: () {
                setState(() {
                  if (_isPlaying) {
                    _isPlaying = false;
                    _controller.pause();
                  } else {
                    _isPlaying = true;
                    _controller.play();
                  }
                });
              },
              child: _playView(context),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: _controlView(context),
          ),
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: FloatingActionButton(
              onPressed: () {
                Get.back();
              },
              child: const Icon(Icons.close),
            ),
          ),
        ],
      ),
    );
  }
}
