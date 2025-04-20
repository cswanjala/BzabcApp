import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/store/search_store_items_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/data/repository/store_repository/store_repository.dart';
import 'package:bzabcflutter/app/data/repository/subscriptions_repository/subscriptions_repository.dart';
import 'package:bzabcflutter/app/modules/learners/controllers/learners_controller.dart';
import 'package:bzabcflutter/app/network/exceptions/app_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:get/get.dart';

enum UIStateEnrolledStudents {
  loading,
  error,
  ready,
}

class EnrollmentsController extends BaseController {
  final StoreRepository _storeRepository =
      Get.find(tag: (StoreRepository).toString());
  final pagingController = PagingController();

  RxList<SearchStoreItemResponse> allCourses = <SearchStoreItemResponse>[].obs;

  final showCoursesTab = false.obs;
  late Rx<UIStateEnrolledStudents> pageUIStateEnrolledStudents =
      UIStateEnrolledStudents.loading.obs;

  RxList<dynamic> selectedCourses = [].obs;
  final showNextButton = false.obs;
  final allSubscriptions = <SubscriptionEnrollmentResponse>[].obs;
  final enrolledCourses = <Assigned>[].obs;
  final _assignedStudentsIds = <int>{}.obs;
  var manuallyChoosedStudentsIds = <int>{}.obs;
  final selectedChildIndex = 0.obs;

  Set<int> get assignedStudentsIds => _assignedStudentsIds.toSet();

  bool get showApplyButton =>
      purchasedSubsriptionWithAwailableStudents() != null;

  @override
  void onHidden() {}

  @override
  void onInit() {
    showBaseWidgets.value = false;
    super.onInit();
    getEnrollments();
  }

  void changeChildIndex(int? value) {
    selectedChildIndex.value = value!;
  }

  Assigned? get selectedChild {
    return selectedChildIndex.value < enrolledCourses.length
        ? enrolledCourses[selectedChildIndex.value]
        : null;
  }

  bool isStudentAssignedOrManuallyChoosed(int id) {
    return _assignedStudentsIds.contains(id) ||
        manuallyChoosedStudentsIds.contains(id);
  }

  void selectCourse<E>(E course) {
    isSelected(course)
        ? selectedCourses.remove(course)
        : selectedCourses.isEmpty
            ? selectedCourses.add(course)
            : () {};
    if (selectedCourses.isNotEmpty) {
      showNextButton.value = true;
    } else {
      showNextButton.value = false;
    }
  }

  isSelected<E>(E index) => selectedCourses.contains(index);

  final SubscriptionRepository _subscriptionRepository =
      Get.find(tag: (SubscriptionRepository).toString());

<<<<<<< HEAD
/// Assigns a student to a particular course
=======
  /// Assigns a student to a particular course
>>>>>>> review
  void assignCourse(
      {required int courseId,
      required int studentId,
      required int? purchasedSubscriptionId}) {
    if (!pagingController.canLoadNextPage()) return;

    int? subscriptionId = purchasedSubscriptionId;
    subscriptionId ??= allSubscriptions
<<<<<<< HEAD
          .firstWhereOrNull((element) => (element.isFree == true))
          ?.id;
=======
        .firstWhereOrNull((element) => (element.isFree == true))
        ?.id;
>>>>>>> review
    if (subscriptionId == null) return;

    pagingController.isLoadingPage = true;
    var coursesService = _subscriptionRepository.subscriptionAssignStudent(
      courseId,
      subscriptionId,
      studentId,
    );

    callDataService(
      coursesService,
      onSuccess: (value) {
        getEnrollments();
      },
      onError: (e) {
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );

    pagingController.isLoadingPage = false;
  }

  void getCourses() {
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
  }

  void _handleClassroomFetch(BaseResponse<SearchStoreItemsResponse> response) {
    allCourses.value = response.data.data;
    showCoursesTab.value = true;
  }

  getEnrollments() {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var enrollmentsService =
        _subscriptionRepository.getUsersEnrollmentsSubscriptionsList();

    callDataService(
      enrollmentsService,
      onSuccess: _handleEnrollmentsFetch,
      onError: (e) {
        pageUIStateEnrolledStudents.value = UIStateEnrolledStudents.error;
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );
    getCourses();
    pagingController.isLoadingPage = false;
  }

  void _handleEnrollmentsFetch(
      BaseResponse<SubscriptionEnrollmentsResponse> response) {
    pageUIStateEnrolledStudents.value = UIStateEnrolledStudents.ready;
    allSubscriptions.value = response.data.data;
    _setupAssignedStudentsId();

    List<Assigned> resultList = [];
    for (SubscriptionEnrollmentResponse subItem in response.data.data) {
      for (Assigned assignedItem in subItem.assigned) {
        final isUniq = resultList
                .firstWhereOrNull((element) => element.id == assignedItem.id) ==
            null;
        if (assignedItem.isParentStudent && isUniq) {
          resultList.add(assignedItem);
        }
      }
    }
    resultList.sort((a, b) => (a.name ?? '').compareTo(b.name ?? ''));
    enrolledCourses.value = resultList;
    //to update 'Assigned' label in 'Choose Course' section
    selectedChildIndex.refresh();
  }

  List<SubscriptionEnrollmentResponse> _purchasedSubscriptions() {
    return allSubscriptions
        .where((element) => !(element.isFree ?? true))
        .toList();
  }

  SubscriptionEnrollmentResponse? purchasedSubsriptionWithAwailableStudents() {
    for (final item in _purchasedSubscriptions()) {
      if (_assignedStudentsIds.length < (item.allowedStudents ?? 0)) {
        return item;
      }
    }
    return null;
  }

  void _setupAssignedStudentsId() {
    Set<int> result = {};
    for (final subItem in _purchasedSubscriptions()) {
      for (final assignedItem in subItem.assigned) {
        result.add(assignedItem.id);
      }
    }
    _assignedStudentsIds(result);
  }

  unAssignStudent(int courseId) {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var unAssignService =
        _subscriptionRepository.subscriptionUnassignStudent(courseId);

    callDataService(
      unAssignService,
      onSuccess: _handleUnAssignStudent,
      onError: (e) {
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );
    pagingController.isLoadingPage = false;
  }

  void _handleUnAssignStudent(bool response) {
    if (response == true) {
      getEnrollments();
    }

    return;
  }

  Future<void> changeAutoGuide(bool value, int childId) async {
    if (!pagingController.canLoadNextPage()) return;

    selectedChild?.autoguide = value;
    update();

    pagingController.isLoadingPage = true;
    final autoGuideService = _subscriptionRepository.autoGuideEnrollmentUpdate(
      childId,
      value,
    );

    await callDataService(
      autoGuideService,
      onSuccess: (newvalue) {
        if (Get.isRegistered<LearnersController>()) {
          Get.find<LearnersController>().setAutoGuide(value, childId);
        }
      },
      onError: (e) {
        selectedChild?.autoguide = !value;
        update();
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );

    pagingController.isLoadingPage = false;
  }

  Future<void> navigateToChooseStudents() async {
    final subscription = purchasedSubsriptionWithAwailableStudents();
    if (subscription == null) return;

    var result =
        await Get.toNamed(Routes.enrollmentsChooseStudents, arguments: {
      'students': enrolledCourses.toList(),
      'subscription': subscription,
      'assignedStudentsIds': _assignedStudentsIds.toSet(),
      'manuallyChoosedStudentsIds': manuallyChoosedStudentsIds.toSet(),
    });

    if (result is Set<int>) {
      manuallyChoosedStudentsIds(result);
    }
  }

  Future<void> navigateToSubscription() async {
    if (purchasedSubsriptionWithAwailableStudents() != null) {
<<<<<<< HEAD
      await Get.toNamed(Routes.subscriptionsHasSubNav);
    } else {
      await Get.toNamed(Routes.subscriptionsNav);
=======
      await Get.toNamed(Routes.SubscriptionsHasSubNav);
    } else {
      await Get.toNamed(Routes.SubscriptionsNav);
>>>>>>> review
    }
  }

  @override
  void onClose() {
    allCourses.close();
    allSubscriptions.close();
    showCoursesTab.close();
    selectedCourses.close();
    showNextButton.close();
    enrolledCourses.close();
    _assignedStudentsIds.close();
    manuallyChoosedStudentsIds.close();
    selectedChildIndex.close();
    super.onClose();
  }
}
