import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/modules/transactions/controllers/transactions_controller.dart';
import 'package:bzabcflutter/app/modules/transactions/widget/transaction_view_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TransactionsView extends BaseView<TransactionsController> {
  TransactionsView({super.key});

  @override
  Widget body(BuildContext context) {
    return const TransactionViewContainer();
  }

  @override
  dynamic appBarText() {
    return AppStrings.transactions.tr;
  }

  @override
  bool safeArea() {
    return false;
  }
}
