import 'package:bzabcflutter/app/data/remote/student_courses_remote_data_source/student_courses_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/student_courses_remote_data_source/student_courses_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/repository/student_courses_repository/student_courses_repository.dart';
import 'package:bzabcflutter/app/data/repository/student_courses_repository/student_courses_repository_impl.dart';
import 'package:bzabcflutter/app/modules/choose_course/controllers/choose_course_controller.dart';
import 'package:get/get.dart';

class ChooseCourseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentCoursesRemoteDataSource>(
      () => StudentCoursesRemoteDataSourceImpl(),
      tag: (StudentCoursesRemoteDataSource).toString(),
    );
    Get.lazyPut<StudentCoursesRepository>(
      () => StudentCoursesRepositoryImpl(),
      tag: (StudentCoursesRepository).toString(),
    );

    Get.lazyPut<ChooseCourseController>(
      () => ChooseCourseController(),
      fenix: true,
    );
  }
}
