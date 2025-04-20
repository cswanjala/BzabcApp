import 'package:bzabcflutter/app/core/base/base_controller.dart';

import 'package:get/get.dart';
import 'package:rive/rive.dart';

class MathQuestionController extends BaseController {
  RxString inputString = "".obs;
  double prevValue = 0.0;
  String value = "";
  String? op = "z";

  dynamic controller;

  String calcButtonItems = "cr%d789/456x123-0.=+s<>e";

  @override
  bool get fetchUser => false;

   @override
  void onHidden() {
  }

  void onRiveInit(Artboard artBoard) {
    controller = StateMachineController.fromArtboard(
      artBoard,
      "State Machine Calculator",
      onStateChange: (stateMachineName, stateName) {
        //the state changes each time a key is pressed
        _keyPicker(stateName);
      },
    ) as StateMachineController;
    artBoard.addController(controller);
  }

  // Supply a callback if you wish.
  void setCallBack(Function(String keyValue)? func) {
    _callBack = func;
  }

  Function(String keyValue)? _callBack;

  void _keyPicker(keyValue) {
    if (keyValue != "Idle") {
      _setValue(keyValue);
      _callBack?.call(keyValue); //send the value back to the calling question
    }
  }

  // Set the appropriate value
  void _setValue(keyValue) {
    //listen, this code seems to not do anything, but i won't prune it until i've looked at the other question types and I can be certain that's the case
    switch (keyValue) {
      case "c":
        op = null;
        prevValue = 0.0;
        value = "";
        inputString.value = "";
        break;
      case "%":
        inputString.value =
            ((double.tryParse(value) ?? 0) / 100).toStringAsFixed(2);

        break;
      case ".":
      case "<=":
      case "+/-":
        break;
      case "x":
      case "+":
      case "-":
      case "/":
        op = keyValue;
        value = '';
        prevValue = (double.tryParse(inputString.value) ?? 0);
        inputString.value = inputString.value + keyValue;

        break;
      case "=":
        if (op != null) {
          switch (op) {
            case "x":
              inputString.value = (prevValue * (double.tryParse(value) ?? 1))
                  .toStringAsFixed(0);
              break;
            case "+":
              inputString.value = (prevValue + (double.tryParse(value) ?? 0))
                  .toStringAsFixed(0);
              break;
            case "-":
              inputString.value = (prevValue - (double.tryParse(value) ?? 0))
                  .toStringAsFixed(0);
              break;
            case "/":
              inputString.value = (prevValue / (double.tryParse(value) ?? 1))
                  .toStringAsFixed(2);
              break;
          }

          op = null;
          prevValue = (double.tryParse(inputString.value) ?? 0);
          value = '';
          break;
        }
        break;
      default:
        if (isNumber(keyValue)) {
          if (op != null) {
            inputString.value = inputString + keyValue;
            value = value + keyValue;
          } else {
            inputString.value = "" + keyValue;
            value = value + keyValue;
            op = 'z';
          }
        }
    }
  }

  bool isNumber(String? s) {
    if (s == null) {
      return false;
    }
    return double.tryParse(s) != null;
  }

  String doesContainDecimal(dynamic result) {
    if (result.toString().contains('.')) {
      List<String> splitDecimal = result.toString().split('.');
      if (!(int.parse(splitDecimal[1]) > 0)) {
        return result = splitDecimal[0].toString();
      }
    }
    return result;
  }
}
