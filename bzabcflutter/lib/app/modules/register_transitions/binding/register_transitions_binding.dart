import 'package:bzabcflutter/app/data/remote/user_remote_data_source/user_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/user_remote_data_source/user_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository_impl.dart';
import 'package:bzabcflutter/app/modules/register_child/controllers/register_child_controller.dart';
import 'package:bzabcflutter/app/modules/register_choose_course/controllers/register_choose_course_controller.dart';
import 'package:bzabcflutter/app/modules/register_parent/controllers/register_parent_controller.dart';
import 'package:bzabcflutter/app/modules/register_transitions/controllers/register_transitions_controller.dart';
import 'package:get/get.dart';

class RegisterTransitionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterParentController>(() => RegisterParentController());
    Get.lazyPut<RegisterChildController>(() => RegisterChildController());
    Get.lazyPut<RegisterChooseCourseController>(
        () => RegisterChooseCourseController());

    Get.lazyPut<RegisterTransitionsController>(
      () => RegisterTransitionsController(),
    );
    Get.lazyPut<UserRemoteDataSource>(
      () => UserRemoteDataSourceImpl(),
      tag: (UserRemoteDataSource).toString(),
    );
    Get.lazyPut<UserRepository>(
      () => UserRepositoryImpl(),
      tag: (UserRepository).toString(),
    );
    // Get.lazyPut<ChooseZoneController>(
    //   () => ChooseZoneController(),
    // );
  }
}
