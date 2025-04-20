import 'package:bzabcflutter/app/data/remote/courses_remote_data_source/courses_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/courses_remote_data_source/courses_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/store_remote_data_source/store_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/store_remote_data_source/store_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/subscriptions_remote_data_source/subscriptions_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/subscriptions_remote_data_source/subscriptions_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/repository/courses_repository/courses_repository.dart';
import 'package:bzabcflutter/app/data/repository/courses_repository/courses_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/store_repository/store_repository.dart';
import 'package:bzabcflutter/app/data/repository/store_repository/store_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/student_courses_repository/student_courses_repository.dart';
import 'package:bzabcflutter/app/data/repository/student_courses_repository/student_courses_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/subscriptions_repository/subscriptions_repository.dart';
import 'package:bzabcflutter/app/data/repository/subscriptions_repository/subscriptions_repository_impl.dart';
import 'package:bzabcflutter/app/modules/enrollments/controllers/enrollments_controller.dart';
import 'package:get/get.dart';

class EnrollmentsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EnrollmentsController>(
      () => EnrollmentsController(),
      fenix: true,
    );

    Get.lazyPut<CoursesRemoteDataSource>(
      () => CoursesRemoteDataSourceImpl(),
      tag: (CoursesRemoteDataSource).toString(),
    );

    Get.lazyPut<CoursesRepository>(
      () => CoursesRepositoryImpl(),
      tag: (CoursesRepository).toString(),
    );

    Get.lazyPut<StudentCoursesRepository>(
      () => StudentCoursesRepositoryImpl(),
      tag: (StudentCoursesRepository).toString(),
    );
    Get.lazyPut<SubscriptionRemoteDataSource>(
      () => SubscriptionRemoteDataSourceImpl(),
      tag: (SubscriptionRemoteDataSource).toString(),
    );

    Get.lazyPut<SubscriptionRepository>(
      () => SubscriptionRepositoryImpl(),
      tag: (SubscriptionRepository).toString(),
    );

    Get.lazyPut<StoreRepository>(
      () => StoreRepositoryImpl(),
      tag: (StoreRepository).toString(),
    );

    Get.lazyPut<StoreRemoteDataSource>(
      () => StoreRemoteDataSourceImpl(),
      tag: (StoreRemoteDataSource).toString(),
    );
  }
}
