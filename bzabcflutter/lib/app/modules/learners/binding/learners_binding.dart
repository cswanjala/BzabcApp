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
import 'package:bzabcflutter/app/data/repository/subscriptions_repository/subscriptions_repository.dart';
import 'package:bzabcflutter/app/data/repository/subscriptions_repository/subscriptions_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository_impl.dart';
import 'package:bzabcflutter/app/modules/learners/controllers/learners_controller.dart';
import 'package:get/instance_manager.dart';

class LearnersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LearnersController>(() => LearnersController());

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

    Get.lazyPut<StudentsRemoteDataSource>(
      () => StudentsRemoteDataSourceImpl(),
      tag: (StudentsRemoteDataSource).toString(),
    );

    Get.lazyPut<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(),
      tag: (AuthRemoteDataSource).toString(),
    );

    Get.lazyPut<SubscriptionRepository>(
      () => SubscriptionRepositoryImpl(),
      tag: (SubscriptionRepository).toString(),
    );

    Get.lazyPut<UserRemoteDataSource>(
      () => UserRemoteDataSourceImpl(),
      tag: (UserRemoteDataSource).toString(),
    );
  }
}
