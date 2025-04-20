import 'package:bzabcflutter/app/data/remote/student_courses_remote_data_source/student_courses_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/student_courses_remote_data_source/student_courses_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/repository/student_courses_repository/student_courses_repository.dart';
import 'package:bzabcflutter/app/data/repository/student_courses_repository/student_courses_repository_impl.dart';
import 'package:bzabcflutter/app/modules/course_details/controllers/course_details_controller.dart';
import 'package:get/get.dart';

class CourseDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CourseDetailsController>(
      () => CourseDetailsController(),
      fenix: true,
    );
    Get.lazyPut<StudentCoursesRemoteDataSource>(
        () => StudentCoursesRemoteDataSourceImpl(),
        tag: (StudentCoursesRemoteDataSource).toString());
    Get.lazyPut<StudentCoursesRepository>(() => StudentCoursesRepositoryImpl(),
        tag: (StudentCoursesRepository).toString());
  }
}
