/// avatar.dart
///
/// User avatar display element
///
library;

import 'package:bzabcflutter/app/modules/course_nav/model/unit_indicator_stat.dart';
import 'package:bzabcflutter/app/core/widget/core/bzbutton.dart';
import 'package:bzabcflutter/app/core/widget/core/bzimage.dart';
import 'package:flutter/material.dart';

/// Button for course navigation screen representing a "Unit"
/// structure in the course, grouping one or more lessons.
class UnitButton extends StatelessWidget {
  static const neW = 0;
  static const inProgress = 1;
  static const done = 2;

  static const List<String> _iconMap = [
    "assets/static/unit_grey.png",
    "assets/static/unit_yellow.png",
    "assets/static/unit_green.png"
  ];

  final dynamic unitName;
  final dynamic thumbnailKey;
  final dynamic progress;
  final dynamic hilite;

  final dynamic onTap;
  final double width;

  const UnitButton({super.key,
    this.unitName,
    this.thumbnailKey,
    this.progress = neW,
    this.onTap,
    this.hilite,
    this.width = 64.0,
  });

  // build()
  @override
  Widget build(BuildContext context) {
    double w = width;
    if (width > 80) {
      w = 64;
    }

    return Container(
      color: hilite ? Colors.amber : Colors.transparent,
      padding: const EdgeInsets.all(4.0),
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.translucent,
        child: Stack(
          fit: StackFit.passthrough,
          children: [
            /// The main "button", using appropriate background asset

            Positioned(
              top: 2.0,
              left: (width - w - 4.0) / 2.0,
              right: (width - w - 4.0) / 2.0,
              child: Stack(
                children: [
                  BzButton(
                    size: w - 4.0,
                    asset: _iconMap[progress],
                  ),
                  if (thumbnailKey != null)
                    Container(
                      padding: const EdgeInsets.all(4),
                      child: BzImage(
                        uri: thumbnailKey,
                      ),
                    ),
                ],
              ),
            ),

            /// The name overlay.
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                alignment: Alignment.bottomCenter,
                constraints: BoxConstraints(
                  maxWidth: width,
                ),
                child: Container(
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius:
                        const BorderRadius.all(Radius.circular(4)),
                    border: Border.all(
                      width: 1,
                      color: const Color(0xFF333333),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      unitName,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UnitSmallIcon extends StatelessWidget {
  final String thumbnailKey;
  final int progress;
  final UnitIndicatorStat stat;
  const UnitSmallIcon({super.key,
    required this.thumbnailKey,
    this.progress = UnitButton.neW,
    this.stat = UnitIndicatorStat.none,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    // 
=======
    // : implement build
>>>>>>> review
    return Container(
      padding: const EdgeInsets.all(1),
      decoration: _decoration(),
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(UnitButton._iconMap[progress]),
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(2),
          child: Center(
            child: BzImage(
              uri: thumbnailKey,
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _decoration() {
    return const BoxDecoration();
  }
}
