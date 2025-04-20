import 'package:flutter/material.dart';

/// navbar.dart
///
/// Navbar element that appears on every nav screen.
/// This has four buttons:
///   autoguide, courses, stop, and parents


class BzNavBar extends StatelessWidget {
  const BzNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.blue,
            Colors.deepPurple
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0.0, 1.0]
        ),
      )
    );
  }

}