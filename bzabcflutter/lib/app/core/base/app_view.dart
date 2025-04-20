import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:screen_layout/screen_layout.dart';

abstract class AppView extends BaseView<BaseController> {
  AppView({super.key});
}

abstract class AppBaseView extends AppScreenState {}
