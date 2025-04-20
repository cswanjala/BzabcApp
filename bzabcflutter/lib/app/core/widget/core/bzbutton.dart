/// bzbutton.dart
///
library;

import 'package:flutter/cupertino.dart';

class BzButton extends StatelessWidget {
  final dynamic onTap;
  final dynamic asset;
  final dynamic size;

  const BzButton(
    {super.key,
      this.onTap,
      this.asset,
      this.size =64.0,
    });

  @override
  Widget build(BuildContext context) {
    return
        SizedBox(
          height: size,
          child: GestureDetector(
            onTap: onTap,
            child: Image.asset(asset,
            ),
          ),
        );
  }

}