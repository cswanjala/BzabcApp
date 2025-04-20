import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager_impl.dart';
import 'package:bzabcflutter/app/data/remote/auth_remote_data_source/auth_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/auth_remote_data_source/auth_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/students_remote_data_source/students_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/students_remote_data_source/students_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/user_remote_data_source/user_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/user_remote_data_source/user_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/students_repository/students_repository.dart';
import 'package:bzabcflutter/app/data/repository/students_repository/students_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/teachers_repository/teachers_repository.dart';
import 'package:bzabcflutter/app/data/repository/teachers_repository/teachers_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository_impl.dart';
import 'package:bzabcflutter/app/modules/teacher_learner/controller/teacher_learners_controller.dart';
import 'package:get/instance_manager.dart';

class TeacherLearnersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeacherLearnersController>(() => TeacherLearnersController());

    Get.lazyPut<StudentsRepository>(
      () => StudentsRepositoryImpl(),
      tag: (StudentsRepository).toString(),
    );

    Get.lazyPut<PreferenceManager>(
      () => PreferenceManagerImpl(),
      tag: (PreferenceManager).toString(),
    );

    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImpl(),
      tag: (AuthRepository).toString(),
    );

    Get.lazyPut<UserRepository>(
      () => UserRepositoryImpl(),
      tag: (UserRepository).toString(),
    );

    Get.lazyPut<TeachersRepository>(
      () => TeachersRepositoryImpl(),
      tag: (TeachersRepository).toString(),
    );

    Get.lazyPut<StudentsRemoteDataSource>(
      () => StudentsRemoteDataSourceImpl(),
      tag: (StudentsRemoteDataSource).toString(),
    );

    Get.lazyPut<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(),
      tag: (AuthRemoteDataSource).toString(),
    );

    Get.lazyPut<UserRemoteDataSource>(
      () => UserRemoteDataSourceImpl(),
      tag: (UserRemoteDataSource).toString(),
    );
  }
}
