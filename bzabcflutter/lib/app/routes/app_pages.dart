import 'package:bzabcflutter/app/modules/add_learner_inside/binding/add_learner_inside_binding.dart';
import 'package:bzabcflutter/app/modules/add_learner_profile/binding/add_learner_profile_binding.dart';
import 'package:bzabcflutter/app/modules/add_learner_profile/views/add_learner_profile_page.dart';
import 'package:bzabcflutter/app/modules/alerts/binding/alerts_binding.dart';
import 'package:bzabcflutter/app/modules/alerts/views/alerts_view.dart';
import 'package:bzabcflutter/app/modules/announcements/binding/announcements_binding.dart';
import 'package:bzabcflutter/app/modules/announcements/views/assignment_view.dart';
import 'package:bzabcflutter/app/modules/choose_course/binding/choose_course_binding.dart';
import 'package:bzabcflutter/app/modules/choose_course/views/choose_course.dart';
import 'package:bzabcflutter/app/modules/choose_unit/binding/choose_unit_binding.dart';
import 'package:bzabcflutter/app/modules/choose_unit/views/choose_unit.dart';
import 'package:bzabcflutter/app/modules/choose_zone/binding/choose_zone_binding.dart';
import 'package:bzabcflutter/app/modules/choose_zone/views/choose_zone.dart';
import 'package:bzabcflutter/app/modules/classroom_nav/binding/classroom_nav_binding.dart';
import 'package:bzabcflutter/app/modules/classroom_nav/views/classroom_nav.dart';
import 'package:bzabcflutter/app/modules/course_details/binding/course_details_binding.dart';
import 'package:bzabcflutter/app/modules/course_details/views/course_details.dart';
import 'package:bzabcflutter/app/modules/course_nav/binding/course_nav_binding.dart';
import 'package:bzabcflutter/app/modules/course_nav/views/course_nav.dart';
import 'package:bzabcflutter/app/modules/dashboard/binding/dashboard_binding.dart';
import 'package:bzabcflutter/app/modules/downloads/binding/download_binding.dart';
import 'package:bzabcflutter/app/modules/downloads/views/downloads_view.dart';
import 'package:bzabcflutter/app/modules/edit_learner_profile/binding/edit_learner_profile_binding.dart';
import 'package:bzabcflutter/app/modules/edit_learner_profile/views/edit_learner_profile_page.dart';
import 'package:bzabcflutter/app/modules/edit_parent_profile/binding/edit_parent_profile_binding.dart';
import 'package:bzabcflutter/app/modules/edit_parent_profile/views/edit_parent_profile_page.dart';
import 'package:bzabcflutter/app/modules/enrollments/binding/enrollments_binding.dart';
import 'package:bzabcflutter/app/modules/enrollments/views/enrollments_view.dart';
import 'package:bzabcflutter/app/modules/enrollments_choose_students/binding/enrollments_choose_students_binding.dart';
import 'package:bzabcflutter/app/modules/enrollments_choose_students/views/enrollments_choose_students_view.dart';
import 'package:bzabcflutter/app/modules/fail_screen/binding/fail_screen_binding.dart';
import 'package:bzabcflutter/app/modules/game_questions/binding/game_questions_binding.dart';
import 'package:bzabcflutter/app/modules/game_questions/views/game_questions.dart';
import 'package:bzabcflutter/app/modules/kid_score_screen/binding/kid_score_binding.dart';
import 'package:bzabcflutter/app/modules/kid_score_screen/views/kid_score_screen.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/binding/kids_dashboard_binding.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/views/kids_dashboard.dart';
import 'package:bzabcflutter/app/modules/kids_dashboard/widget/kids_dashboard_nav_menu.dart';
import 'package:bzabcflutter/app/modules/landing/binding/landing_binding.dart';
import 'package:bzabcflutter/app/modules/learner_details/binding/learner_details_binding.dart';
import 'package:bzabcflutter/app/modules/learner_details/views/learner_details_nav.dart';
import 'package:bzabcflutter/app/modules/learner_details_treasure/binding/LearnerDetailsTreasureBinding.dart';
import 'package:bzabcflutter/app/modules/learner_details_treasure/views/LearnerDetailsTreasureNav.dart';
import 'package:bzabcflutter/app/modules/learners/binding/learners_binding.dart';
import 'package:bzabcflutter/app/modules/learners/views/learners_nav.dart';
import 'package:bzabcflutter/app/modules/lesson_screen/binding/lesson_screen_binding.dart';
import 'package:bzabcflutter/app/modules/lesson_screen/views/lesson_screen.dart';
import 'package:bzabcflutter/app/modules/list_of_parent_and_student/binding/list_parent_and_student_binding.dart';
import 'package:bzabcflutter/app/modules/list_of_parent_and_student/views/list_parent_and_student_view.dart';
import 'package:bzabcflutter/app/modules/login/binding/login_binding.dart';
import 'package:bzabcflutter/app/modules/login_adult_account/binding/login_adult_account_binding.dart';
import 'package:bzabcflutter/app/modules/login_verify_me/binding/verify_me_binding.dart';
import 'package:bzabcflutter/app/modules/login_verify_me/views/verify_me_screen.dart';
import 'package:bzabcflutter/app/modules/messages_alert/binding/messages_alert_binding.dart';
import 'package:bzabcflutter/app/modules/messages_alert/views/messages_alert_home.dart';
import 'package:bzabcflutter/app/modules/messages_annoucement/binding/messages_annoucement_binding.dart';
import 'package:bzabcflutter/app/modules/messages_annoucement/views/messages_annoucement_home.dart';
import 'package:bzabcflutter/app/modules/messages_assignment/binding/messages_assignment_binding.dart';
import 'package:bzabcflutter/app/modules/messages_assignment/views/messages_assignment_home.dart';
import 'package:bzabcflutter/app/modules/messages_chat/binding/messages_chat_binding.dart';
import 'package:bzabcflutter/app/modules/messages_chat/views/messages_chat_home.dart';
import 'package:bzabcflutter/app/modules/messages_dashboard/binding/messages_dashboard_binding.dart';
import 'package:bzabcflutter/app/modules/messages_dashboard/views/messages_dashboard_home.dart';
import 'package:bzabcflutter/app/modules/messages_group_chat/binding/messages_group_chat_binding.dart';
import 'package:bzabcflutter/app/modules/messages_group_chat/views/messages_group_chat_home.dart';
import 'package:bzabcflutter/app/modules/messages_tabs/binding/messages_tabs_binding.dart';
import 'package:bzabcflutter/app/modules/messages_tabs/views/messages_view.dart';
import 'package:bzabcflutter/app/modules/movie/binding/movie_binding.dart';
import 'package:bzabcflutter/app/modules/movie/views/movieplayer.dart';
import 'package:bzabcflutter/app/modules/new_transaction/binding/new_transaction_binding.dart';
import 'package:bzabcflutter/app/modules/new_transaction/views/new_transaction.dart';
import 'package:bzabcflutter/app/modules/parent_dashboard/binding/parent_dashboard_binding.dart';
import 'package:bzabcflutter/app/modules/parent_dashboard/views/parent_dashboard.dart';
import 'package:bzabcflutter/app/modules/qr_code_generator/binding/qr_code_generator_binding.dart';
import 'package:bzabcflutter/app/modules/qr_code_generator/views/qr_code_generator_view.dart';
import 'package:bzabcflutter/app/modules/qr_code_lesson_scanner/binding/qr_code_lesson_scanner_binding.dart';
import 'package:bzabcflutter/app/modules/qr_code_lesson_scanner/views/qr_code_lesson_scanner_view.dart';
import 'package:bzabcflutter/app/modules/qr_code_scanner/binding/qr_code_scanner_binding.dart';
import 'package:bzabcflutter/app/modules/qr_code_scanner/views/qr_code_scanner_view.dart';
import 'package:bzabcflutter/app/modules/quickstart_detail_screen/binding/quickstart_detail_screen_binding.dart';
import 'package:bzabcflutter/app/modules/quickstart_detail_screen/views/quickstart_detail_screen.dart';
import 'package:bzabcflutter/app/modules/quiz/binding/quiz_binding.dart';
import 'package:bzabcflutter/app/modules/quiz/views/quizscreen.dart';
import 'package:bzabcflutter/app/modules/register_child/binding/register_child_binding.dart';
import 'package:bzabcflutter/app/modules/register_choose_course/binding/register_choose_course_binding.dart';
import 'package:bzabcflutter/app/modules/register_choose_course/views/register_choose_course.dart';
import 'package:bzabcflutter/app/modules/register_parent/binding/register_parent_binding.dart';
import 'package:bzabcflutter/app/modules/register_transitions/binding/register_transitions_binding.dart';
import 'package:bzabcflutter/app/modules/register_transitions/views/register_transitions.dart';
import 'package:bzabcflutter/app/modules/reset_password_success/binding/reset_password_success_binding.dart';
import 'package:bzabcflutter/app/modules/reset_password_success/views/reset_password_success_screen.dart';
import 'package:bzabcflutter/app/modules/select_student_device/binding/select_student_device_binding.dart';
import 'package:bzabcflutter/app/modules/splash/binding/splash_binding.dart';
import 'package:bzabcflutter/app/modules/splash/views/splash.dart';
import 'package:bzabcflutter/app/modules/subscriptions/binding/subscriptions_binding.dart';
import 'package:bzabcflutter/app/modules/subscriptions/views/subscriptions_nav.dart';
import 'package:bzabcflutter/app/modules/summary/binding/summary_binding.dart';
import 'package:bzabcflutter/app/modules/summary/views/quiz_summary.dart';
import 'package:bzabcflutter/app/modules/fail_screen/views/fail_screen.dart';
import 'package:bzabcflutter/app/modules/landing/views/landing_page.dart';
import 'package:bzabcflutter/app/modules/login/views/login.dart';
import 'package:bzabcflutter/app/modules/add_learner_inside/views/add_learner_inside.dart';
import 'package:bzabcflutter/app/modules/dashboard/views/dashboard_nav.dart';
import 'package:bzabcflutter/app/modules/login_adult_account/views/log_in_adult_account_page.dart';
import 'package:bzabcflutter/app/modules/register_child/views/register_child.dart';
import 'package:bzabcflutter/app/modules/register_parent/views/register_parent.dart';
import 'package:bzabcflutter/app/modules/select_student_device/views/student_selection_device.dart';
import 'package:bzabcflutter/app/modules/teacher_dashboard/binding/teacher_dashboard_binding.dart';
import 'package:bzabcflutter/app/modules/teacher_dashboard/views/teacher_dashboard.dart';
import 'package:bzabcflutter/app/modules/teacher_learner/binding/teacher_learners_binding.dart';
import 'package:bzabcflutter/app/modules/teacher_learner/view/teacher_learners.dart';
import 'package:bzabcflutter/app/modules/transactions/binding/transactions_binding.dart';
import 'package:bzabcflutter/app/modules/transactions/views/transactions_view.dart';
import 'package:bzabcflutter/app/modules/wallet_history/binding/wallet_history_binding.dart';
import 'package:bzabcflutter/app/modules/wallet_history/views/wallet_history.dart';
import 'package:bzabcflutter/app/modules/who_is_learning/binding/who_is_learning_binding.dart';
import 'package:bzabcflutter/app/modules/who_is_learning/views/who_is_learning.dart';

import 'package:get/get.dart';

import '../modules/subscriptions/binding/subscriptions_has_sub_binding.dart';
import '../modules/subscriptions/views/subscriptions_has_sub_nav.dart';
part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.initial;

  static final routes = [
    // Program routing

    // Start at the "splash" screen
    GetPage(
      name: Routes.initial,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: Routes.alertsView,
      page: () => AlertsView(),
      binding: AlertsBinding(),
    ),
    GetPage(
      name: Routes.gameQuestions,
      page: () => GameQuestions(),
      binding: GameQuestionsBinding(),
    ),
    GetPage(
      name: Routes.parentDashboard,
      page: () => ParentDashboard(),
      binding: ParentDashboardBinding(),
    ),
    GetPage(
      name: Routes.teacherDashboard,
      page: () => TeacherDashboard(),
      binding: TeacherDashboardBinding(),
    ),
    GetPage(
      name: Routes.announcementsView,
      page: () => AnnouncementsView(),
      binding: AnnouncementsBinding(),
    ),
    GetPage(
      name: Routes.enrollments,
      page: () => EnrollmentsView(),
      binding: EnrollmentsBinding(),
    ),
    GetPage(
      name: Routes.enrollmentsChooseStudents,
      page: () => EnrollmentsChooseStudentsView(),
      binding: EnrollmentsChooseStudentsBinding(),
    ),
    GetPage(
      name: Routes.subscriptionsNav,
      page: () => SubscriptionsView(),
      binding: SubscriptionsBinding(),
    ),
    GetPage(
      name: Routes.transactions,
      page: () => TransactionsView(),
      binding: TransactionsBinding(),
    ),
    GetPage(
      name: Routes.listOfTeacherAndStudent,
      page: () => ListOfParentAndStudentView(),
      binding: ListOfParentAndStudentBinding(),
    ),
    GetPage(
      name: Routes.alertsView,
      page: () => AlertsView(),
      binding: AlertsBinding(),
    ),

    // The login screen.
    GetPage(
      name: Routes.login,
      page: () => LoginScreen(),
      binding: LoginBinding(),
    ),

    GetPage(
      name: Routes.verifyMe,
      page: () => VerifyMeScreen(),
      binding: VerifyMeBinding(),
      fullscreenDialog: true,
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: Routes.resetPasswordSuccess,
      page: () => ResetPasswordSuccessScreen(),
      binding: ResetPasswordSuccessBinding(),
      fullscreenDialog: true,
      transition: Transition.fadeIn,
    ),

    // Messages screen.
    GetPage(
      name: Routes.messagesDashboard,
      page: () => MessagesDashboardHome(),
      binding: MessagesDashboardBinding(),
    ),
    GetPage(
      name: Routes.messagesChat,
      page: () => MessagesChatHome(),
      binding: MessagesChatBinding(),
    ),
    GetPage(
      name: Routes.messagesGroupChat,
      page: () => MessagesGroupChatHome(),
      binding: MessagesGroupChatBinding(),
    ),
    GetPage(
      name: Routes.messagesAsssignment,
      page: () => MessagesAssignmentHome(),
      binding: MessagesAssignmentBinding(),
    ),
    GetPage(
      name: Routes.messagesAlert,
      page: () => MessagesAlertHome(),
      binding: MessagesAlertBinding(),
    ),
    GetPage(
      name: Routes.messagesAnnouncement,
      page: () => MessagesAnnoucementHome(),
      binding: MessagesAnnoucementBinding(),
    ),
    GetPage(
      name: Routes.messagesTabs,
      page: () => MessagesView(),
      binding: MessagesTabsBinding(),
    ),

    // Class select screen
    GetPage(
      name: Routes.mainNav,
      page: () => ClassroomNavScreen(),
      binding: ClassroomNavBinding(),
    ),
//---------------------Edited by Rohit--------------------------------
    GetPage(
      name: Routes.dashboardNav,
      page: () => DashboardNav(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: Routes.downloadsNav,
      page: () => DownloadsView(),
      binding: DownloadBinding(),
    ),
    GetPage(
      name: Routes.teacherLearners,
      page: () => TeacherLearners(),
      binding: TeacherLearnersBinding(),
    ),
    GetPage(
      name: Routes.learnersNav,
      page: () => LearnersNav(),
      binding: LearnersBinding(),
    ),
    GetPage(
      name: Routes.learnersDetailsNav,
      page: () => LearnerDetailsNav(),
      binding: LearnerDetailsBinding(),
    ),

    GetPage(
      name: Routes.learnerDetailsTreasureNav,
      page: () => LearnerDetailsTreasureNav(),
      binding: LearnerDetailsTreasureBinding(),
    ),
    GetPage(
      name: Routes.newTransaction,
      page: () => NewTransaction(),
      binding: NewTransactionBinding(),
    ),
    GetPage(
      name: Routes.walletHistory,
      page: () => WalletHistory(),
      binding: WalletHistoryBinding(),
    ),
    GetPage(
      name: Routes.chooseCourse,
      page: () => ChooseCourse(),
      binding: ChooseCourseBinding(),
    ),
    GetPage(
      name: Routes.courseDetails,
      page: () => CourseDetails(),
      binding: CourseDetailsBinding(),
    ),
    GetPage(
      name: Routes.chooseUnit,
      page: () => ChooseUnit(),
      binding: ChooseUnitBinding(),
    ),
    GetPage(
      name: Routes.kidsDashboard,
      page: () => KidsDashboard(),
      binding: KidzDashboardBinding(),
    ),

    GetPage(
      name: Routes.adultLoginAccountNav,
      page: () => LoginAdultAccountPage(),
      binding: LoginAdultAccountBinding(),
    ),

    GetPage(
      name: Routes.addLearnerInside,
      page: () => AddLearnerInside(),
      binding: AddLearnerInsideBinding(),
    ),

    GetPage(
      name: Routes.whoIsLearning,
      page: () => WhoIsLearningView(),
      binding: WhoIsLearningBinding(),
    ),

    GetPage(
      name: Routes.selectStudentForDevice,
      page: () => SelectStudentForThisDevice(),
      binding: SelectStudentDeviceBinding(),
    ),
//---------------------------------------------------------------------
    // Course screen
    GetPage(
      name: Routes.course,
      page: () => CourseNavScreen(),
      binding: CourseNavBinding(),
    ),

    // // Movieplayer screen
    GetPage(
      name: Routes.movie,
      page: () => MovieScreen(),
      binding: MovieBinding(),
    ),

    // // Switch Interest - choose zone
    GetPage(
      name: Routes.chooseZone,
      page: () => ChooseZone(),
      binding: ChooseZoneBinding(),
    ),

    // // Quiz/Question screen
    GetPage(
      name: Routes.question,
      page: () => QuizScreen(),
      binding: QuizBinding(),
    ),
    // Start at the "splash" screen
    // GetPage(
    //   name: '/',
    //   page: () => AuthTest(),
    //   //page: () => SplashScreen(),
    // ),

    // // Class select screen
    GetPage(
      name: Routes.classroomNavScreen,
      page: () => ClassroomNavScreen(),
      binding: ClassroomNavBinding(),
    ),

    // // Course screen
    GetPage(
      name: Routes.courseNav,
      page: () => CourseNavScreen(),
      binding: CourseNavBinding(),
    ),

    // Movieplayer screen
    GetPage(
      name: Routes.movie,
      page: () => MovieScreen(),
      binding: MovieBinding(),
    ),

    // // Quiz/Question screen
    // GetPage(
    //   name: Routes.Question,
    //   page: () => QuizScreen(),
    //   binding: QuizBinding(),
    // ),

    // Post-quiz screen -DONE 5
    GetPage(
        name: Routes.summary,
        page: () => SummaryScreen(),
        binding: SummaryBinding()),

    GetPage(
<<<<<<< HEAD
      name: Routes.landing,
=======
      name: Routes.Landing,
>>>>>>> review
      page: () => const LandingPage(),
      binding: LandingBinding(),
    ),

    GetPage(
      name: Routes.registerParent,
      page: () => RegisterParent(),
      binding: RegisterParentBinding(),
    ),

    GetPage(
      name: Routes.registerChild,
      page: () => RegisterChild(),
      binding: RegisterChildBinding(),
    ),
    GetPage(
      name: Routes.registerTransactions,
      page: () => RegisterTransitions(),
      binding: RegisterTransitionsBinding(),
    ),

    GetPage(
      name: Routes.registerChooseCourse,
      page: () => RegisterChooseCourse(),
      binding: RegisterChooseCourseBinding(),
    ),

    GetPage(
      name: Routes.quickstartDetailScreen,
      page: () => QuickstartDetailScreen(),
      binding: QuickstartDetailScreenBinding(),
    ),

    GetPage(
      name: Routes.editParentProfilePage,
      page: () => EditParentProfilePage(),
      binding: EditParentProfileBinding(),
    ),

    GetPage(
      name: Routes.editLearnerProfilePage,
      page: () => EditLearnerProfilePage(),
      binding: EditLearnerProfileBinding(),
    ),

    GetPage(
      name: Routes.addLearnerProfilePage,
      page: () => AddLearnerProfilePage(),
      binding: AddLearnerProfileBinding(),
    ),

    GetPage(
<<<<<<< HEAD
      name: Routes.kidsDashboard,
=======
      name: Routes.KidsDashboard,
>>>>>>> review
      page: () => const KidzDashboardNavMenu(),
      binding: KidzDashboardBinding(),
    ),

    GetPage(
      name: Routes.subscriptionsNav,
      page: () => SubscriptionsView(),
      binding: SubscriptionsBinding(),
    ),

    GetPage(
      name: Routes.subscriptionsHasSubNav,
      page: () => SubscriptionsHasSubView(),
      binding: SubscriptionsHasSubBinding(),
    ),

    GetPage(
      name: Routes.qrCodeScan,
      page: () => QRCodeScannerView(),
      binding: QrCodeScannerBinding(),
    ),

    GetPage(
      name: Routes.qrCodeLessonScan,
      page: () => QRCodeLessonScannerView(),
      binding: QrCodeLessonScannerBinding(),
    ),

    GetPage(
      name: Routes.lessonScreen,
      page: () => LessonScreen(),
      binding: LessonScreenBinding(),
    ),

    GetPage(
      name: Routes.kidScoreScreen,
      page: () => KidScoreScreen(),
      binding: KidScoreBinding(),
    ),

    GetPage(
      name: Routes.qrCodeGenerate,
      page: () => QrCodeGeneratorScreen(),
      binding: QrCodeGeneratorBinding(),
    ),
    // Fatal Error page
    GetPage(
      name: Routes.fail,
      page: () => FailScreen(),
      binding: FailScreenBinding(),
    ),
    // GetPage(
    //   name: Routes.testingScreen,
    //   page: () => TestingScreen(),
    //   binding: TestingBinding(),
    // ),
  ];
}
