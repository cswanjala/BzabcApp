import 'package:flutter/material.dart';

class PauseButton extends StatelessWidget {
  const PauseButton({
    super.key,
    required this.onTap,
    required this.isPaused,
    this.size = 44.0,
  });

  final void Function() onTap;
  final double size;
  final bool isPaused;

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    // 
=======
    // : implement build
>>>>>>> review
    return MaterialButton(
      onPressed: onTap,
      padding: EdgeInsets.zero,
      height: size,
      minWidth: size,
      child: Icon(
        isPaused ? Icons.play_arrow_rounded : Icons.pause,
        color: Colors.white,
        size: size,
      ),
    );
  }
}
