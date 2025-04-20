import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../modules/game_questions/controllers/game_questions_controller.dart';
// import 'package:screen_layout/screen_layout.dart';

class KeypadLayout extends StatelessWidget {
  KeypadLayout({super.key});

  final GamePlayController _gamePlayController = Get.put(GamePlayController());

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: AppColors.keypadBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        color: Colors.black,
        child: Column(
          children: [
<<<<<<< HEAD
            Expanded(
              child: Row(
                children: [
                  Expanded(child: _keypadButton(Images.icAc, value: 'ac')),
                  Expanded(
                      child: _keypadButton(Images.icPlusMinus, value: '+/-')),
                  Expanded(child: _keypadButton(Images.icPercent, value: '%')),
                  Expanded(
                      child: _keypadButton(Images.icDelete, value: 'del')),
                ],
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                      child: _keypadButton(Images.ic_7,
                          value: '7', isOperator: false)),
                  Expanded(
                      child: _keypadButton(Images.ic_8,
                          value: '8', isOperator: false)),
                  Expanded(
                      child: _keypadButton(Images.ic_9,
                          value: '9', isOperator: false)),
                  Expanded(child: _keypadButton(Images.icDivide, value: '/')),
                ],
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                      child: _keypadButton(Images.ic_4,
                          value: '4', isOperator: false)),
                  Expanded(
                      child: _keypadButton(Images.ic_5,
                          value: '5', isOperator: false)),
                  Expanded(
                      child: _keypadButton(Images.ic_6,
                          value: '6', isOperator: false)),
                  Expanded(
                      child: _keypadButton(Images.icMultiply, value: 'x')),
                ],
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                      child: _keypadButton(Images.ic_1,
                          value: '1', isOperator: false)),
                  Expanded(
                      child: _keypadButton(Images.ic_2,
                          value: '2', isOperator: false)),
                  Expanded(
                      child: _keypadButton(Images.ic_3,
                          value: '3', isOperator: false)),
                  Expanded(child: _keypadButton(Images.icMinus, value: '-')),
                ],
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                      child: _keypadButton(Images.ic_0,
                          value: '0', isOperator: false)),
                  Expanded(child: _keypadButton(Images.icDot, value: '.')),
                  Expanded(child: _keypadButton(Images.icEqual, value: '=')),
                  Expanded(child: _keypadButton(Images.icPlus, value: '+')),
                ],
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                      child: _keypadButton(Images.icStrikeOut, value: '/')),
                  Expanded(
                      child: _keypadButton(Images.icLessThat, value: '<')),
                  Expanded(
                      child: _keypadButton(Images.icGreaterThan, value: '>')),
                  Expanded(
                      flex: 3,
                      child: _keypadButton(Images.icReturn, value: 'return')),
                ],
              ),
            ),
=======
            _buildKeypadRow([
              _keypadButton(Images.ic_ac, value: 'ac'),
              _keypadButton(Images.ic_plus_minus, value: '+/-'),
              _keypadButton(Images.ic_percent, value: '%'),
              _keypadButton(Images.ic_delete, value: 'del'),
            ]),
            _buildKeypadRow([
              _keypadButton(Images.ic_7, value: '7', isOperator: false),
              _keypadButton(Images.ic_8, value: '8', isOperator: false),
              _keypadButton(Images.ic_9, value: '9', isOperator: false),
              _keypadButton(Images.ic_divide, value: '/'),
            ]),
            _buildKeypadRow([
              _keypadButton(Images.ic_4, value: '4', isOperator: false),
              _keypadButton(Images.ic_5, value: '5', isOperator: false),
              _keypadButton(Images.ic_6, value: '6', isOperator: false),
              _keypadButton(Images.ic_multiply, value: 'x'),
            ]),
            _buildKeypadRow([
              _keypadButton(Images.ic_1, value: '1', isOperator: false),
              _keypadButton(Images.ic_2, value: '2', isOperator: false),
              _keypadButton(Images.ic_3, value: '3', isOperator: false),
              _keypadButton(Images.ic_minus, value: '-'),
            ]),
            _buildKeypadRow([
              _keypadButton(Images.ic_0, value: '0', isOperator: false),
              _keypadButton(Images.ic_dot, value: '.'),
              _keypadButton(Images.ic_eqaul, value: '='),
              _keypadButton(Images.ic_plus, value: '+'),
            ]),
            _buildKeypadRow([
              _keypadButton(Images.ic_strike_out, value: '/'),
              _keypadButton(Images.ic_less_than, value: '<'),
              _keypadButton(Images.ic_greater_than, value: '>'),
              Expanded(
                flex: 3,
                child: _keypadButton(Images.ic_return, value: 'return'),
              ),
            ]),
>>>>>>> review
          ],
        ),
      ),
    );
  }

  Widget _buildKeypadRow(List<Widget> buttons) {
    return Expanded(
      child: Row(children: buttons.map((button) => Expanded(child: button)).toList()),
    );
  }

  Widget _keypadButton(String iconPath,
      {required String value, bool isOperator = true}) {
    return InkWell(
      onTap: () {
        keyPadOperator(value, isOperator);
      },
      child: Image.asset(
        iconPath,
        fit: BoxFit.fill,
      ),
    );
  }

  void keyPadOperator(String value, bool isOperator) {
    if (!isOperator) {
      if (kDebugMode) {
        print('keyPadOperator IF $value');
      }
      _gamePlayController.getAns(value);
    } else {
      if (kDebugMode) {
        print('keyPadOperator ELSE $value');
      }
      switch (value) {
        case 'ac':
          _gamePlayController.clearAns();
          break;
        case 'del':
          _gamePlayController.deleteAns();
          break;
        case 'return':
          _gamePlayController.checkAns();
          break;
        default:
        // Handle other operators if needed
          break;
      }
    }
  }
}
