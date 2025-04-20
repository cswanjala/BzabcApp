import 'package:bzabcflutter/app/data/remote/auth_remote_data_source/auth_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/auth_remote_data_source/auth_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/checkout_remote_data_source/checkout_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/checkout_remote_data_source/checkout_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/classrooms_remote_data_source/classrooms_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/classrooms_remote_data_source/classrooms_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/countries_remote_data_source/countries_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/countries_remote_data_source/countries_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/courses_remote_data_source/courses_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/courses_remote_data_source/courses_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/history_remote_data_source/history_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/history_remote_data_source/history_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/homeroom_remote_data_source/homeroom_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/homeroom_remote_data_source/homeroom_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/message_remote_data_source/message_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/message_remote_data_source/message_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/my_profile_remote_data_source/my_profile_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/my_profile_remote_data_source/my_profile_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/parents_remote_data_source/parents_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/parents_remote_data_source/parents_rewards_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/reports_remote_data_source/reports_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/reports_remote_data_source/reports_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/school_remote_data_source/school_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/school_remote_data_source/school_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/signup_remote_data_source/signup_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/signup_remote_data_source/signup_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/store_remote_data_source/store_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/store_remote_data_source/store_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/student_courses_remote_data_source/student_courses_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/student_courses_remote_data_source/student_courses_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/student_rewards_remote_data_source/student_rewards_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/student_rewards_remote_data_source/student_rewards_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/students_remote_data_source/students_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/students_remote_data_source/students_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/subscriptions_remote_data_source/subscriptions_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/subscriptions_remote_data_source/subscriptions_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/survey_remote_data_source/survey_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/survey_remote_data_source/survey_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/teachers_remote_data_source/teachers_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/teachers_remote_data_source/teachers_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/user_remote_data_source/user_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/user_remote_data_source/user_remote_data_source_impl.dart';
import 'package:get/get.dart';

class RemoteSourceBindings implements Bindings {
  @override
  void dependencies() {
  
    Get.lazyPut<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(),
      tag: (AuthRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<CheckoutRemoteDataSource>(
      () => CheckoutRemoteDataSourceImpl(),
      tag: (CheckoutRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<ClassroomRemoteDataSource>(
      () => ClassroomsRemoteDataSourceImpl(),
      tag: (ClassroomRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<CountriesRemoteDataSource>(
      () => CountriesRemoteDataSourceImpl(),
      tag: (CountriesRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<CoursesRemoteDataSource>(
      () => CoursesRemoteDataSourceImpl(),
      tag: (CoursesRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<HistoryRemoteDataSource>(
      () => HistoryRemoteDataSourceImpl(),
      tag: (HistoryRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<HomeroomRemoteDataSource>(
      () => HomeroomRemoteDataSourceImpl(),
      tag: (HomeroomRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<MessageRemoteDataSource>(() => MessageRemoteDataSourceImpl(),
        tag: (MessageRemoteDataSource).toString(), fenix: true);

    Get.lazyPut<MyProfileRemoteDataSource>(
      () => MyProfileRemoteDataSourceImpl(),
      tag: (MyProfileRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<ParentsRemoteDataSource>(
      () => ParentsRemoteDataSourceImpl(),
      tag: (ParentsRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<ReportsRemoteDataSource>(
      () => ReportsRemoteDataSourceImpl(),
      tag: (ReportsRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<SchoolRemoteDataSource>(
      () => SchoolRemoteDataSourceImpl(),
      tag: (SchoolRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<SignupRemoteDataSource>(
      () => SignupRemoteDataSourceImpl(),
      tag: (SignupRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<StoreRemoteDataSource>(
      () => StoreRemoteDataSourceImpl(),
      tag: (StoreRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<StudentCoursesRemoteDataSource>(
      () => StudentCoursesRemoteDataSourceImpl(),
      tag: (StudentCoursesRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<StudentRewardsRemoteDataSource>(
      () => StudentRewardsRemoteDataSourceImpl(),
      tag: (StudentRewardsRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<StudentsRemoteDataSource>(
      () => StudentsRemoteDataSourceImpl(),
      tag: (StudentsRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<SubscriptionRemoteDataSource>(
      () => SubscriptionRemoteDataSourceImpl(),
      tag: (SubscriptionRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<SurveyRemoteDataSource>(
      () => SurveyRemoteDataSourceImpl(),
      tag: (SurveyRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<TeachersRemoteDataSource>(
      () => TeachersRemoteDataSourceImpl(),
      tag: (TeachersRemoteDataSource).toString(),
      fenix: true,
    );

    Get.lazyPut<UserRemoteDataSource>(
      () => UserRemoteDataSourceImpl(),
      tag: (UserRemoteDataSource).toString(),
      fenix: true,
    );
  }
}
