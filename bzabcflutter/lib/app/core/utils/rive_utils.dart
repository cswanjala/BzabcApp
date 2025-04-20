import 'package:flutter/foundation.dart';
import 'package:rive/rive.dart';

///
///
/// Supplies a list only during Development.
String listRiveComponents(
    {List<Artboard>? artboards, StateMachineController? controller}) {
  //
  String components = '';

  // Supplies a list only during Development.
  if (kDebugMode) {
    //
    if (artboards != null) {
      //
      for (final artBoard in artboards) {
        //
        for (final ani in artBoard.animations) {
          //
          if (ani is StateMachine) {
            components = '$components\nStateMachine:';
          } else {
            components = '$components\nAnimation:';
          }
          components = '$components ${ani.name}';
        }
      }
    }

    if (controller != null && controller.inputs.isNotEmpty) {
      //
      components = '$components\n\r\n\rinputs:\n\r';

      for (final input in controller.inputs) {
        //
        components = '$components${input.name}\n';
      }
    }
  }
  return components;
}
