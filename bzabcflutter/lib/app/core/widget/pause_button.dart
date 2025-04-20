import 'package:flutter/material.dart';

class PauseButton extends StatelessWidget {
  const PauseButton({
    super.key,
    this.onTap,
    this.size = 44.0,
  });

  final void Function()? onTap;
  final double size;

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
        Icons.pause,
        color: Colors.white,
        size: size,
      ),
    );
  }
}
