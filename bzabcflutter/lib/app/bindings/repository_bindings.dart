import 'package:bzabcflutter/app/core/base/base_login_controller.dart';
import 'package:bzabcflutter/app/data/remote/profile_service.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/checkout_repository/checkout_repository.dart';
import 'package:bzabcflutter/app/data/repository/checkout_repository/checkout_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/classrooms_repository/classrooms_repository.dart';
import 'package:bzabcflutter/app/data/repository/classrooms_repository/classrooms_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/countries_repository/countries_repository.dart';
import 'package:bzabcflutter/app/data/repository/countries_repository/countries_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/courses_repository/courses_repository.dart';
import 'package:bzabcflutter/app/data/repository/courses_repository/courses_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/history_repository/history_repository.dart';
import 'package:bzabcflutter/app/data/repository/history_repository/history_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/homeroom_repository/homeroom_repository.dart';
import 'package:bzabcflutter/app/data/repository/homeroom_repository/homeroom_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/messages_repository/messages_repository.dart';
import 'package:bzabcflutter/app/data/repository/messages_repository/messages_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/myprofile_repository/myprofile_repository.dart';
import 'package:bzabcflutter/app/data/repository/myprofile_repository/myprofile_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/parents_repository/parents_repository.dart';
import 'package:bzabcflutter/app/data/repository/parents_repository/parents_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/reports_repository/reports_repository.dart';
import 'package:bzabcflutter/app/data/repository/reports_repository/reports_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/school_repository/school_repository.dart';
import 'package:bzabcflutter/app/data/repository/school_repository/school_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/signup_repository/signup_repository.dart';
import 'package:bzabcflutter/app/data/repository/signup_repository/signup_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/store_repository/store_repository.dart';
import 'package:bzabcflutter/app/data/repository/store_repository/store_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/student_courses_repository/student_courses_repository.dart';
import 'package:bzabcflutter/app/data/repository/student_courses_repository/student_courses_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/students_repository/students_repository.dart';
import 'package:bzabcflutter/app/data/repository/students_repository/students_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/subscriptions_repository/subscriptions_repository.dart';
import 'package:bzabcflutter/app/data/repository/subscriptions_repository/subscriptions_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/survey_repository/survey_repository.dart';
import 'package:bzabcflutter/app/data/repository/survey_repository/survey_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/teachers_repository/teachers_repository.dart';
import 'package:bzabcflutter/app/data/repository/teachers_repository/teachers_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository_impl.dart';
import 'package:bzabcflutter/flavors/app_properties.dart';
import 'package:get/get.dart';

class RepositoryBindings implements Bindings {
  @override
  void dependencies() {
    /// ApplicationProperties is our #1 service.
    Get.putAsync(
      () async => ApplicationProperties(),
      tag: (ApplicationProperties).toString(),
    );

    Get.lazyPut<BaseLoginController>(() => BaseLoginController(), fenix: true);

    /// BzApi is the new API system.

    /// ProfileService is everything to do with getting user profile info.
    /// This includes the user's class/course subscriptions
    Get.putAsync(
      () async => ProfileService().init(),
      tag: (ProfileService).toString(),
    );

    // Get.lazyPut<Repository>(
    //   () => RepositoryImpl(),
    //   tag: (Repository).toString(),
    // );

    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImpl(),
      tag: (AuthRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<StudentCoursesRepository>(
      () => StudentCoursesRepositoryImpl(),
      tag: (StudentCoursesRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<SignupRepository>(
      () => SignupRepositoryImpl(),
      tag: (SignupRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<CheckoutRepository>(
      () => CheckoutRepositoryImpl(),
      tag: (CheckoutRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<UserRepository>(
      () => UserRepositoryImpl(),
      tag: (UserRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<SchoolRepository>(
      () => SchoolRepositoryImpl(),
      tag: (SchoolRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<CoursesRepository>(
      () => CoursesRepositoryImpl(),
      tag: (CoursesRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<ClassroomsRepository>(
      () => ClassroomsRepositoryImpl(),
      tag: (ClassroomsRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<CountriesRepository>(
      () => CountriesRepositoryImpl(),
      tag: (CountriesRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<SubscriptionRepository>(
      () => SubscriptionRepositoryImpl(),
      tag: (SubscriptionRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<HistoryRepository>(
      () => HistoryRepositoryImpl(),
      tag: (HistoryRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<HomeroomRepository>(
      () => HomeroomRepositoryImpl(),
      tag: (HomeroomRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<MessagesRepository>(
      () => MessagesRepositoryImpl(),
      tag: (MessagesRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<MyProfileRepository>(
      () => MyProfileRepositoryImpl(),
      tag: (MyProfileRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<ParentsRepository>(
      () => ParentsRepositoryImpl(),
      tag: (ParentsRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<ReportsRepository>(
      () => ReportsRepositoryImpl(),
      tag: (ReportsRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<SchoolRepository>(
      () => SchoolRepositoryImpl(),
      tag: (SchoolRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<SignupRepository>(
      () => SignupRepositoryImpl(),
      tag: (SignupRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<StoreRepository>(
      () => StoreRepositoryImpl(),
      tag: (StoreRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<StudentCoursesRepository>(
      () => StudentCoursesRepositoryImpl(),
      tag: (StudentCoursesRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<StudentsRepository>(
      () => StudentsRepositoryImpl(),
      tag: (StudentsRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<TeachersRepository>(
      () => TeachersRepositoryImpl(),
      tag: (TeachersRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<SubscriptionRepository>(
      () => SubscriptionRepositoryImpl(),
      tag: (SubscriptionRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<SurveyRepository>(
      () => SurveyRepositoryImpl(),
      tag: (SurveyRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<TeachersRepository>(
      () => TeachersRepositoryImpl(),
      tag: (ReportsRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<UserRepository>(
      () => UserRepositoryImpl(),
      tag: (UserRepository).toString(),
      fenix: true,
    );

    Get.lazyPut<CoursesRepository>(
      () => CoursesRepositoryImpl(),
      tag: (CoursesRepository).toString(),
      fenix: true,
    );
  }
}
