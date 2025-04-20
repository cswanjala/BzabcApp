// ignore_for_file: file_names

import 'package:bzabcflutter/app/data/remote/user_remote_data_source/user_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/user_remote_data_source/user_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository_impl.dart';
import 'package:bzabcflutter/app/modules/learner_details_treasure/controllers/learner_details_treasure_controller.dart';
import 'package:get/instance_manager.dart';

class LearnerDetailsTreasureBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LearnerDetailsTreasureController>(
      () => LearnerDetailsTreasureController(),
    );

    Get.lazyPut<UserRepository>(
      () => UserRepositoryImpl(),
      tag: (UserRepository).toString(),
    );

    Get.lazyPut<UserRemoteDataSource>(
      () => UserRemoteDataSourceImpl(),
      tag: (UserRemoteDataSource).toString(),
      fenix: true,
    );
  }
}
