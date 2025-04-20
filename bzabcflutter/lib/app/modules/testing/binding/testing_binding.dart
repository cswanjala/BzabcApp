import 'package:bzabcflutter/app/data/remote/auth_remote_data_source/auth_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/auth_remote_data_source/auth_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/classrooms_remote_data_source/classrooms_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/classrooms_remote_data_source/classrooms_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/school_remote_data_source/school_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/school_remote_data_source/school_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/classrooms_repository/classrooms_repository.dart';
import 'package:bzabcflutter/app/data/repository/classrooms_repository/classrooms_repository_impl.dart';
import 'package:bzabcflutter/app/modules/testing/controllers/testing_controller.dart';
import 'package:get/get.dart';

class TestingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TestingController>(() => TestingController());
    Get.lazyPut<SchoolRemoteDataSource>(() => SchoolRemoteDataSourceImpl());
    Get.lazyPut<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(),
      tag: (AuthRemoteDataSource).toString(),
    );
    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImpl(),
      tag: (AuthRepository).toString(),
    );

    Get.lazyPut<ClassroomRemoteDataSource>(
      () => ClassroomsRemoteDataSourceImpl(),
      tag: (ClassroomRemoteDataSource).toString(),
    );
    Get.lazyPut<ClassroomsRepository>(
      () => ClassroomsRepositoryImpl(),
      tag: (ClassroomsRepository).toString(),
    );
  }
}
