import 'package:bzabcflutter/app/data/remote/user_remote_data_source/user_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/user_remote_data_source/user_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/modules/kid_score_screen/controllers/kid_score_controller.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository_impl.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/controllers/kids_dashboard_controller.dart';
import 'package:get/get.dart';

class KidScoreBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KidScoreController>(
      () => KidScoreController(),
    );
    Get.lazyPut<UserRemoteDataSource>(
      () => UserRemoteDataSourceImpl(),
      tag: (UserRemoteDataSource).toString(),
    );
    Get.lazyPut<UserRepository>(
      () => UserRepositoryImpl(),
      tag: (UserRepository).toString(),
    );

    Get.lazyPut<KidsDashboardController>(() => KidsDashboardController());
  }
}
