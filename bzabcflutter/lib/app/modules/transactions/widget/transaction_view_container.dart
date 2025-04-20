import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/widget/fliping_switch.dart';
import 'package:bzabcflutter/app/data/model/store/transaction_list_response.dart';
import 'package:bzabcflutter/app/modules/transactions/controllers/transactions_controller.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:get/get.dart';
import 'package:native_device_orientation/native_device_orientation.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:flutter/material.dart';

class TransactionViewContainer extends AppWidgetState {
<<<<<<< HEAD
  const TransactionViewContainer({Key? key}) : super(key: key);
=======
  const TransactionViewContainer({super.key});
>>>>>>> review

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    TransactionsController controller = Get.find<TransactionsController>();
    return NativeDeviceOrientationReader(builder: (context) {
      final orientation = NativeDeviceOrientationReader.orientation(context);
      return Padding(
        padding: EdgeInsets.only(
          left: orientation == NativeDeviceOrientation.landscapeLeft
              ? MediaQuery.of(context).viewPadding.left
              : 0.0,
          right: orientation == NativeDeviceOrientation.landscapeRight
              ? MediaQuery.of(context).viewPadding.right
              : 0.0,
        ),
        child: SizedBox(
          height: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: FlippingSwitch(
                  color: AppColors.colorPrimaryGreen,
                  backgroundColor: AppColors.darkBlue,
                  leftLabel: AppStrings.transactions.tr,
                  rightLabel: AppStrings.bookstore.tr,
                  width: ScreenHelpers.isMobile ? 50.w : 60.w,
                  height: ScreenHelpers.isMobile ? 54 : 64,
                  onChanged: (value) {
                    if (value) {
                      Future.delayed(const Duration(milliseconds: 1000))
                          .then((value) {
                        // Get.toNamed(Routes.DashboardNav);
                      });
                    } else {
                      Future.delayed(const Duration(milliseconds: 1000))
                          .then((value) {
                        // Get.toNamed(Routes.WhoIsLearning);
                      });
                    }
                  },
                ),
              ),
              Expanded(
                flex: 3,
                child: Obx(() {
                  return DataTable2(
                      dataTextStyle: const TextStyle(color: Colors.white),
                      headingTextStyle: TextStyle(
                          color: Colors.grey.shade400,
                          fontWeight: FontWeight.bold,
                          fontSize: 15.0.sp),
                      columnSpacing: 12,
                      horizontalMargin: 12,
                      minWidth: 600,
                      columns: [
                        const DataColumn(
                          label: Text('#'),
                        ),
                        DataColumn(
                          label: Text(AppStrings.invoice.tr),
                        ),
                        DataColumn(
                          label: Text(AppStrings.items.tr),
                        ),
                        DataColumn(
                          label: Text(AppStrings.typeString.tr),
                        ),
                        DataColumn(
                          label: Text(AppStrings.status.tr),
                          numeric: true,
                        ),
                        DataColumn(
                          label: Text(AppStrings.total.tr),
                        ),
                        DataColumn(
                          label: Text(AppStrings.date.tr),
                        ),
                      ],
                      rows: List<DataRow>.generate(
                          controller.transactionList.length, (index) {
                        // return DataRow(cells: [
                        //   DataCell(Text(index.toString())),
                        //   DataCell(Text('B' * (10 - (index + 5) % 10))),
                        //   DataCell(Text('C' * (15 - (index + 5) % 10))),
                        //   DataCell(Text('D' * (15 - (index + 10) % 10))),
                        //   DataCell(Text(((index + 0.1) * 25.4).toString())),
                        //   DataCell(Text(((index + 0.1) * 25.4).toString())),
                        //   DataCell(Text(((index + 0.1) * 25.4).toString()))
                        // ]);

                        return DataRow(cells: [
                          DataCell(Text(index.toString())),
                          DataCell(Text(((controller.transactionList[index]
                                  as TransactionDataResponse)
                              .invoiceNo
                              .toString()))),
                          DataCell(Text((index.toString()))),
                          DataCell(Text(((controller.transactionList[index]
                                  as TransactionDataResponse)
                              .paymentType
                              .toString()))),
                          DataCell(Text(((controller.transactionList[index]
                                  as TransactionDataResponse)
                              .status
                              .toString()))),
                          DataCell(Text(((controller.transactionList[index]
                                  as TransactionDataResponse)
                              .total
                              .toString()))),
                          DataCell(Text(((controller.transactionList[index]
                                  as TransactionDataResponse)
                              .createdAt
                              .toString()))),
                        ]);
                      }));
                }),
              )
            ],
          ),
        ),
      );
    });
  }
}
