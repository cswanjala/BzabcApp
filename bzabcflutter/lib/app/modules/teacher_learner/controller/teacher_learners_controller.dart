import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/utils/rewards_ui_states.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/model/homerooms/assigned_students_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_list_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_response.dart';
import 'package:bzabcflutter/app/data/model/teachers/teacher_list_students_report_response.dart';
import 'package:bzabcflutter/app/data/model/teachers/teacher_students_report_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository.dart';
import 'package:bzabcflutter/app/data/repository/homeroom_repository/homeroom_repository.dart';
import 'package:bzabcflutter/app/data/repository/students_repository/students_repository.dart';
import 'package:bzabcflutter/app/data/repository/teachers_repository/teachers_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/network/exceptions/app_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:bzabcflutter/app/network/exceptions/base_exception.dart';
import 'package:bzabcflutter/app/routes/app_pages.dart';
import 'package:get/get.dart';

enum StudentUIState {
  studentLoading,
  studentError,
  studentReady,
}

class TeacherLearnersController extends BaseController {
  final StudentsRepository _studentsRepository =
      Get.find(tag: (StudentsRepository).toString());

  final HomeroomRepository _homeroomRepository =
      Get.find(tag: (HomeroomRepository).toString());

  final PreferenceManager _localStorage =
      Get.find(tag: (PreferenceManager).toString());

  final AuthRepository _authRepository =
      Get.find(tag: (AuthRepository).toString());

  final UserRepository _userRepository =
      Get.find(tag: (UserRepository).toString());

  final TeachersRepository _teachersRepository =
      Get.find(tag: (TeachersRepository).toString());

  final pagingController = PagingController();

  var allStudents = <StudentResponse>[].obs;
  var studentIdAutoguideInfo = <int, bool>{}.obs;
  var allStudentsReports = <TeacherStudentsReportResponse>[].obs;
  var userRewards = <UserReward>[];
  Rx<RewardsUIState> rewardsUIState = RewardsUIState.rewardsLoading.obs;

  @override
  void onInit() {
    super.onInit();
    showBaseWidgets.value = true;
    getStudents();
    getStudentsReports();
  }

   @override
  void onHidden() {
  }

  @override
  void onClose() {
    allStudentsReports.close();
    allStudents.close();
    studentIdAutoguideInfo.close();
    super.onClose();
  }

  void onDataChangeAction() {
    getStudents();
    getStudentsReports();
  }

  void _refreshGridData() {
    allStudentsReports.refresh();
  }

  void getStudents() {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var studentService = _studentsRepository.getStudentsList();

    callDataService(
      studentService,
      onSuccess: _handleStudentsFetch,
      onError: (e) {
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );

    _loadUserRewards();
    pagingController.isLoadingPage = false;
  }

  void getStudentsReports() {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var teachersStudentReportService =
        _teachersRepository.getTeacherStudentReportList();

    callDataService(
      teachersStudentReportService,
      onSuccess: _handleTeachersStudentReportFetch,
      onError: (e) {
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _loadStrudentsAutoguide() {
    Set<int> homeroomIds = allStudents
        .where((student) => student.homeroomId != null)
        .map((student) => student.homeroomId!)
        .toSet();

    for (var element in homeroomIds) {
      _getAssignedStudentsByHomeroom(element);
    }
  }

  void _getAssignedStudentsByHomeroom(int id) {
    final homeroomService =
        _homeroomRepository.getAssignedStudentsByHomeroomId(id: id);

    callDataService(
      homeroomService,
      onSuccess: _handleAssignedStudentsByHomeroomId,
      onError: (e) {
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );
  }

  void _handleAssignedStudentsByHomeroomId(
      BaseResponse<AssignedStudentsResponse> response) async {
    final students = response.data.data;

    for (var element in students) {
      if (element.autoguide == 1) {
        studentIdAutoguideInfo[element.id] = true;
      } else {
        studentIdAutoguideInfo.remove(element.id);
      }
    }
    _refreshGridData();
  }

  void toggleAutguideForAll() {
    Set<int> homeroomIds = allStudents
        .where((student) => student.homeroomId != null)
        .map((student) => student.homeroomId!)
        .toSet();
    if (homeroomIds.isEmpty) {
      return;
    }

    Map<int, bool> initialState =
        studentIdAutoguideInfo.isEmpty ? {} : Map.from(studentIdAutoguideInfo);
    bool isAllOn = false;
    if (studentIdAutoguideInfo.isEmpty) {
      isAllOn = true;
    }

    if (isAllOn) {
      for (var element in allStudents) {
        if (element.homeroomId != null) {
          studentIdAutoguideInfo[element.id] = true;
        }
      }
    } else {
      studentIdAutoguideInfo.value = {};
    }

    _refreshGridData();

    for (int homeroomId in homeroomIds) {
      List<int> homeroomStudents = [];
      if (isAllOn) {
        homeroomStudents = allStudents
            .where((student) => student.homeroomId == homeroomId)
            .map((student) => student.id)
            .toSet()
            .toList();
      }
      _changeAutoguide(homeroomId, homeroomStudents, initialState);
    }
  }

  void toggleAutoguideStudent(int studentId) {
    final homeroomId = allStudents
        .firstWhereOrNull((element) => element.id == studentId)
        ?.homeroomId;
    if (homeroomId == null) return;

    Map<int, bool> initialState =
        studentIdAutoguideInfo.isEmpty ? {} : Map.from(studentIdAutoguideInfo);
    if (studentIdAutoguideInfo[studentId] != null) {
      studentIdAutoguideInfo.remove(studentId);
    } else {
      studentIdAutoguideInfo[studentId] = true;
    }

    _refreshGridData();

    List<int> autoguideStudentIds = allStudents
        .where((student) =>
            student.homeroomId == homeroomId &&
            (studentIdAutoguideInfo[student.id] != null))
        .map((e) => e.id)
        .toSet()
        .toList();

    _changeAutoguide(homeroomId, autoguideStudentIds, initialState);
  }

  void _changeAutoguide(
      int homeroomId, List<int> studentIds, Map<int, bool> initialState) {
    if (!pagingController.canLoadNextPage()) return;
    pagingController.isLoadingPage = true;

    final homeroomService = _homeroomRepository.homeroomAutoGuideId(
        iD: homeroomId, studentIds: studentIds);

    callDataService(
      homeroomService,
      onSuccess: (response) {
        _handleChangeAutoguide(true, initialState);
      },
      onError: (e) {
        _handleChangeAutoguide(false, initialState);
        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleChangeAutoguide(bool success, Map<int, bool> initialState) async {
    if (!success) {
      studentIdAutoguideInfo.value = initialState;
      _refreshGridData();
    }
  }

  void _loadUserRewards() {
    rewardsUIState.value = RewardsUIState.rewardsLoading;
    final service = _userRepository.getUserRewards();

    callDataService(
      service,
      onSuccess: _handleUserRewardsFetch,
      onError: (e) {
        rewardsUIState.value = RewardsUIState.rewardsError;

        if (e is AppException) {
          showErrorMessage(e.message);
        }
      },
    );
  }

  void _handleUserRewardsFetch(
      BaseResponse<UserRewardsResponse> response) async {
    userRewards = response.data.items;
    rewardsUIState.value = RewardsUIState.rewardsReady;
  }

  void _handleStudentsFetch(BaseResponse<StudentListResponse> response) async {
    allStudents.value = response.data.data;
    _loadStrudentsAutoguide();
  }

  _handleTeachersStudentReportFetch(
      BaseResponse<TeacherListStudentsReportResponse> response) async {
    allStudentsReports.value = response.data.data;
  }

  void studentLogin({required String username}) async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    var loginService = _authRepository.studentLogin(username);

    callDataService(
      loginService,
      onSuccess: _handleLoginSuccess,
      onError: (e) {
        if (e is BaseApiException) {
          showMessage(e.message);

          if (e.errors != null && e.errors!.isNotEmpty) {
            if (e.errors!.keys.toList().contains('email')) {
              // emailErrorText.value = e.errors!['email']![0];
              // emailValidator.value = true;
            }
          }
        } else if (e is BaseException) {
          showMessage(e.message);
        }
      },
    );

    pagingController.isLoadingPage = false;
  }

  void _handleLoginSuccess(BaseResponse<TokenResponse> response) async {
    await _localStorage.secureStorageDeleteAuthDataExeptRememberMe();

    if (response.data.token != null && response.data.refreshToken != null) {
      _localStorage.secureStorageWriteMultipe(values: {
        "token": response.data.token!,
        "refresh_token": response.data.refreshToken!,
        "expire_at": response.data.expiresAt ?? 0,
      });

      Get.offAllNamed(Routes.kidsDashboard);

      // if (userData.data.roles[0].userRole == UserRole.PARENTS) {
      //   if (userData.data.email == null || userData.data.email == "") {
      //     Get.offAllNamed(Routes.AdultLoginAccountNav);
      //   }
      //   Get.offAllNamed(Routes.ChooseZone);
      // } else {
      //   if (userData.data.email == null || userData.data.email == "") {
      //     Get.offAllNamed(Routes.AdultLoginAccountNav);
      //   }

      //   Get.offAllNamed(Routes.KidsDashboard);
      // }
    } else {
      showErrorMessage("token not valid");
    }

    return;
  }
}
