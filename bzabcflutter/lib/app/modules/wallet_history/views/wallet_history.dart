import 'dart:math';

import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/modules/wallet_history/controllers/wallet_history_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class WalletHistory extends BaseView<WalletHistoryController> {
  WalletHistory({super.key});

  @override
  Widget body(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.1.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Obx(() => Container(
                    color: Colors.white,
                    width: double.infinity,
                    height: double.infinity,
                    alignment: Alignment.center,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: controller.historyItems.isEmpty
                          ? (controller.fetchDone.value
                              ? ThemeText.headingThree("No Data Found")
                              : Container())
                          : Column(
                              children: [
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: DataTable(
                                    onSelectAll: (b) {},
                                    sortAscending: true,
                                    showCheckboxColumn: false,
                                    dataRowHeight: 42,
                                    columnSpacing: 25,
                                    columns: <DataColumn>[
                                      _dataColumnWidget(AppStrings.date.tr),
                                      _dataColumnWidget('Amount'),
                                      _dataColumnWidget('Action'),
                                      _dataColumnWidget(
                                          AppStrings.description.tr),
                                      _dataColumnWidget('Lifetime'),
                                      _dataColumnWidget('BZ Points'),
                                      _dataColumnWidget('Wallet'),
                                    ],
                                    rows: controller.historyItems.map((item) {
                                      return DataRow(
                                        onSelectChanged: (b) {},
                                        cells: [
                                          _dataCellWidget(
                                              item.date.split(' ').first),
                                          _dataCellWidget('${item.amount}',
                                              textColor: item.amount < 0
                                                  ? ThemeColor.redColor
                                                  : ThemeColor.green00Color),
                                          _dataCellWidget(item.amount < 0
                                              ? 'Spent'
                                              : 'Earned'),
                                          _dataCellWidget(
                                              item.notes.length <= 50
                                                  ? item.notes
                                                  : item.notes.substring(
                                                        0,
                                                        min<int>(
                                                            item.notes.length,
                                                            47),
                                                      ) +
                                                      '...'),
                                          _dataCellWidget(
                                              '${item.lifetimePoints}'),
                                          _dataCellWidget('${item.bzPoints}'),
                                          _dataCellWidget(
                                              '${item.walletPoints}'),
                                        ],
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ],
                            ),
                    ),
                  )),
            ),
          ],
        ),
      ),
    );
  }

  DataColumn _dataColumnWidget(String headingText) {
    return DataColumn(
      label: Text(
        headingText,
        style: const TextStyle(
            color: AppColors.tableBlackColor,
            fontWeight: FontWeight.w700,
            fontSize: 17.0),
      ),
    );
  }

  DataCell _dataCellWidget(String text, {Color? textColor}) {
    return DataCell(
      Text(
        text,
        style: TextStyle(
          color: textColor ?? AppColors.tableBlackColor,
          fontWeight: FontWeight.w400,
          fontSize: ScreenHelpers.isMobile ? 12 : 14,
        ),
      ),
      showEditIcon: false,
      placeholder: false,
    );
  }

  @override
  String? appBarText() {
    return 'Wallet History';
  }

  bool isAppBarWithProfileAndZone() => false;

  @override
  List<Widget>? appBarActions(BuildContext context) {
    return [
      IconButton(
<<<<<<< HEAD
          onPressed: () => controller.logout(context), icon: const Icon(Icons.logout))
=======
          onPressed: () => controller.logout(context),
          icon: const Icon(Icons.logout))
>>>>>>> review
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
