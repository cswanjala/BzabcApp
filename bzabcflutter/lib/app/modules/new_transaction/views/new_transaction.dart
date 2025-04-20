import 'dart:io';

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_styles.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/core/widget/widgets/bordered_button.dart';
import 'package:bzabcflutter/app/core/widget/widgets/form_text_field_container.dart';
import 'package:bzabcflutter/app/modules/new_transaction/controllers/new_transaction_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class NewTransaction extends BaseView<NewTransactionController> {
  NewTransaction({super.key});

  @override
  Widget body(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);

        if (!currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
        }
      },
      child: _contentView(context),
    );
  }

  Widget _contentView(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: (Platform.isIOS && ScreenHelpers.isMobile)
            ? EdgeInsets.symmetric(
                horizontal: 4.5.w,
              )
            : EdgeInsets.symmetric(
                horizontal: ScreenHelpers.isMobile ? 50 : 100,
              ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: ScreenHelpers.isMobile ? 10 : 40),
            Align(
              alignment: Alignment.centerLeft,
              child: ThemeText.subheading(
                'Balance: ${controller.userReward?.walletPoints ?? '0'}',
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: ScreenHelpers.isMobile ? 20 : 50),
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                if (controller.canSpent) {
                  FocusScope.of(context).requestFocus(FocusNode());
                  controller.showPicker(context);
                }
              },
              child: Obx(
                () => _inputView(
                    controller.actionFocusNode,
                    controller.actionController,
                    'Action',
                    controller.actionErrorText.value,
                    enabled: false),
              ),
            ),
            const SizedBox(height: 20),
            Obx(
              () => _inputView(
                  controller.amountFocusNode,
                  controller.amountController,
                  'Amount',
                  controller.amountErrorText.value,
                  keyboardType: TextInputType.number),
            ),
            const SizedBox(height: 20),
            Obx(
              () => _inputView(
                  controller.descriptionFocusNode,
                  controller.descriptionController,
                  'Description',
                  controller.descriptionErrorText.value,
                  keyboardType: TextInputType.multiline),
            ),
            SizedBox(
              height: ScreenHelpers.isMobile ? 20 : 80,
            ),
            _doneButton(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _inputView(FocusNode? focusNode, TextEditingController? teController,
      String hintText, String errorText,
      {TextInputType? keyboardType, bool? isSecure, bool enabled = true}) {
    final isMultiline =
        (keyboardType ?? TextInputType.text) == TextInputType.multiline;
    return SizedBox(
      height: isMultiline ? (isMobile ? 100 : 150) : (isMobile ? 44 : 75),
      child: FormInputFieldContainer(
        focusNode: focusNode,
        controller: teController,
        backgroundColor: AppColors.appBarColor,
        borderColor: Colors.white.withOpacity(0.2),
        maxLines: isMultiline ? null : 1,
        expands: isMultiline ? true : false,
        borderWidth: 1,
        borderRadius: ScreenHelpers.isMobile ? 12 : 17,
        underlineBorder: false,
        labelTextStyle:
            ThemeStyle.subheadingStyle.copyWith(color: Colors.white),
        textStyle: ThemeStyle.subheadingStyle.copyWith(color: Colors.white),
        textAlign: TextAlign.left,
        textAlignVertical:
            isMultiline ? TextAlignVertical.top : TextAlignVertical.center,
        onFieldSubmitted: (value) {},
        // ignore: unrelated_type_equality_checks
        textInputAction: keyboardType == isMultiline
            ? TextInputAction.newline
            : TextInputAction.next,
        keyboardType: keyboardType ?? TextInputType.text,
        hintText: hintText,
        obscureText: isSecure ?? false,
        enabled: enabled,
        suffixIcon: Builder(builder: (c) {
          return errorText.isNotEmpty
              ? InkWell(
                  child: const Icon(
                    Icons.error,
                    color: Colors.redAccent,
                    size: 22,
                  ),
                  onTap: () {
                    controller.showToolTip(
                      c,
                      errorText,
                    );
                  },
                )
              : const SizedBox(width: 0, height: 0);
        }),
      ),
    );
  }

  Widget _doneButton(BuildContext context) {
    return BorderedButton(
      width: ScreenHelpers.isMobile ? 55.w : 55.w,
      height: ScreenHelpers.isMobile ? 50 : 65,
      backgroundColor: AppColors.colorPrimaryGreen,
      borderWidth: 0,
      onTap: () {
        controller.validate();
      },
      child: ThemeText.subheading(
        AppStrings.done.tr,
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  @override
  String? appBarText() {
    return 'New Transaction';
  }

  bool isAppBarWithProfileAndZone() => false;

  @override
  List<Widget>? appBarActions(BuildContext context) {
    return [
      IconButton(
          onPressed: () => controller.logout(context), icon: const Icon(Icons.logout))
    ];
  }

  @override
  bool safeArea() {
    return false;
  }

  @override
  bool resizeToAvoidBottomInset() {
    return true;
  }
}