import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MenuButton extends StatelessWidget {
  const MenuButton({
    super.key,
    required this.onTap,
    this.size = 44.0,
  });

  final void Function() onTap;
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
      child: SvgPicture.asset(
        'assets/svgs/course-menu-icon.svg',
        width: size,
        height: size,
      ),
    );
  }
}
