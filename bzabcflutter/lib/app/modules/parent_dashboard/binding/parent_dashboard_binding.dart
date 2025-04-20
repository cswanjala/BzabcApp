import 'package:bzabcflutter/app/modules/choose_course/controllers/choose_course_controller.dart';
import 'package:bzabcflutter/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:bzabcflutter/app/modules/downloads/controllers/downloads_controller.dart';
import 'package:bzabcflutter/app/modules/enrollments/controllers/enrollments_controller.dart';
import 'package:bzabcflutter/app/modules/learners/controllers/learners_controller.dart';
import 'package:bzabcflutter/app/modules/list_of_parent_and_student/controllers/list_parent_and_student_controller.dart';
import 'package:bzabcflutter/app/modules/messages/controllers/messages_controller.dart';
import 'package:bzabcflutter/app/modules/messages_tabs/controllers/messages_tabs_controller.dart';
import 'package:bzabcflutter/app/modules/parent_dashboard/controllers/parent_dashboard_controller.dart';
import 'package:bzabcflutter/app/modules/qr_code_scanner/controllers/qr_code_scanner_controller.dart';
import 'package:bzabcflutter/app/modules/subscriptions/controllers/subscriptions_controller.dart';
import 'package:bzabcflutter/app/modules/transactions/controllers/transactions_controller.dart';
import 'package:get/instance_manager.dart';

class ParentDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentDashboardController>(() => ParentDashboardController());
    Get.lazyPut<ChooseCourseController>(() => ChooseCourseController());
    Get.lazyPut<LearnersController>(() => LearnersController());
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<MessagesController>(() => MessagesController());
    Get.lazyPut<MessagesTabsController>(() => MessagesTabsController());
    Get.lazyPut<DownloadsController>(() => DownloadsController());
    Get.lazyPut<EnrollmentsController>(() => EnrollmentsController());
    Get.lazyPut<SubscriptionsController>(() => SubscriptionsController());
    Get.lazyPut<TransactionsController>(() => TransactionsController());
    Get.lazyPut<QrCodeScannerController>(() => QrCodeScannerController());
    Get.lazyPut<ListOfParentAndStudentController>(
        () => ListOfParentAndStudentController());

    // Get.lazyPut<StoreRepository>(
    //   () => StoreRepositoryImpl(),
    //   tag: (StoreRepository).toString(),
    // );

    // Get.lazyPut<StoreRemoteDataSource>(
    //   () => StoreRemoteDataSourceImpl(),
    //   tag: (StoreRemoteDataSource).toString(),
    // );

    // Get.lazyPut<StudentsRemoteDataSource>(
    //   () => StudentsRemoteDataSourceImpl(),
    //   tag: (StudentsRemoteDataSource).toString(),
    // );

    // Get.lazyPut<AuthRemoteDataSource>(
    //   () => AuthRemoteDataSourceImpl(),
    //   tag: (AuthRemoteDataSource).toString(),
    // );

    // Get.lazyPut<UserRemoteDataSource>(
    //   () => UserRemoteDataSourceImpl(),
    //   tag: (UserRemoteDataSource).toString(),
    // );

    // Get.lazyPut<LearnersController>(() => LearnersController());

    // Get.lazyPut<StudentsRepository>(
    //   () => StudentsRepositoryImpl(),
    //   tag: (StudentsRepository).toString(),
    // );

    // Get.lazyPut<PreferenceManager>(
    //   () => PreferenceManagerImpl(),
    //   tag: (PreferenceManager).toString(),
    // );

    // Get.lazyPut<AuthRepository>(
    //   () => AuthRepositoryImpl(),
    //   tag: (AuthRepository).toString(),
    // );

    // Get.lazyPut<UserRepository>(
    //   () => UserRepositoryImpl(),
    //   tag: (UserRepository).toString(),
    // );
  }
}
