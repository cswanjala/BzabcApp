import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:rive/rive.dart';

/// loading_widget.dart
///

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const RiveAnimation.asset(RiveFiles.loadingAnimation);
  }
}
