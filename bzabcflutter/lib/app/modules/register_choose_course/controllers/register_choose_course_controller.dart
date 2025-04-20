import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/store/search_store_items_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/data/repository/store_repository/store_repository.dart';
import 'package:bzabcflutter/app/data/repository/subscriptions_repository/subscriptions_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/app_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:get/get.dart';

class RegisterChooseCourseController extends BaseController {
<<<<<<< HEAD
  // ignore: unused_field
  final CoursesRepository _classroomRepository =
      Get.find(tag: (CoursesRepository).toString());
  // ignore: unused_field
  final StudentCoursesRepository _studentCRlassroomRepository =
      Get.find(tag: (StudentCoursesRepository).toString());
=======
>>>>>>> review

  final SubscriptionRepository _subscriptionRepository =
      Get.find(tag: (SubscriptionRepository).toString());

  final StoreRepository _storeRepository =
      Get.find(tag: (StoreRepository).toString());

  RxList<SearchStoreItemResponse> allCourses = <SearchStoreItemResponse>[].obs;
  late SubscriptionEnrollmentsResponse enrollmentResponse;

  final pagingController = PagingController();

  var enrolledCourses = [].obs;
  var showNextButton = false.obs;
  var showCoursesTab = true.obs;
  //filters
  // var selectPublisher = ''.obs;
  // var selectSubject = ''.obs;
  // var selectLevel = ''.obs;

  // List<String> publisherItems = [
  //   'BZabc',
  // ];
  // List<String> subjectItems = [
  //   'English for Kids',
  // ];
  // List<String> levelItems = [
  //   'Elementry Grade1',
  //   'Kindy Starter',
  // ];

  // final formKey = new GlobalKey<FormState>();

   @override
  void onHidden() {
  }

  @override
  void onInit() {
    super.onInit();
    getCourses();
  }

  @override
  void onClose() {
    allCourses.close();
    enrolledCourses.close();
    showNextButton.close();
    showCoursesTab.close();
    super.onClose();
  }

  void getCourses() {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    // Future<BaseResponse<StudentClassRoomsResponse>> coursesService =
    //     _studentClassroomRepository.getClassrooms();
    var coursesService = _storeRepository.getStoreParentItems();

    callDataService(
      coursesService,
      onSuccess: _handleClassroomFetch,
      onError: (e) {
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );
    getEnrollments();

    pagingController.isLoadingPage = false;
  }

  getEnrollments() {
    var enrollmentsService =
        _subscriptionRepository.getUsersEnrollmentsSubscriptionsList();

    callDataService(
      enrollmentsService,
      onSuccess: _handleEnrollmentsFetch,
      onError: (e) {
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );
  }

  assignCourse(int courseId, int subscriptionId, int studentId) {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    // Future<BaseResponse<StudentClassRoomsResponse>> coursesService =
    //     _studentClassroomRepository.getClassrooms();
    var coursesService = _subscriptionRepository.subscriptionAssignStudent(
      courseId,
      subscriptionId,
      studentId,
    );

    callDataService(
      coursesService,
      onSuccess: (value) {
        // Get.offAllNamed(Routes.ChooseZone);

        Get.offAllNamed(Routes.registerTransactions, arguments: 4);
      },
      onError: (e) {
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleClassroomFetch(
      BaseResponse<SearchStoreItemsResponse> response) async {
    for (var element in response.data.data) {
      allCourses.add(element);
    }

    return;
  }

  void _handleEnrollmentsFetch(
      BaseResponse<SubscriptionEnrollmentsResponse> response) {
    enrollmentResponse = response.data;

    for (var element in enrollmentResponse.data[0].assigned) {
      enrolledCourses.add(element);
    }
  
    return;
  }
}
