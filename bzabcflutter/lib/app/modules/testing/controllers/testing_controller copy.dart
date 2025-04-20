<<<<<<< HEAD
=======
// ignore_for_file: file_names
// import 'package:bzabcflutter/app/core/base/base_controller.dart';
// import 'package:bzabcflutter/app/core/base/paging_controller.dart';
// import 'package:bzabcflutter/app/core/model/base_response.dart';
// import 'package:bzabcflutter/app/data/model/classrooms/classroom_details_response.dart';
// import 'package:bzabcflutter/app/data/model/token_response.dart';
// import 'package:bzabcflutter/app/data/repository/classrooms_repository/classrooms_repository.dart';
// import 'package:bzabcflutter/app/data/repository/school_repository/school_repository.dart';
// import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
// import 'package:bzabcflutter/app/modules/testing/views/testing.dart';
// import 'package:get/get.dart';
// import 'package:horizontal_data_table/horizontal_data_table.dart';

// class TestingController extends BaseController {
//   // final Repository _repository = Get.find(tag: (Repository).toString());
//   final UserRepository _userRepository =
//       Get.find(tag: (UserRepository).toString());
//   // final PreferenceManager _localStorage =
//   //     Get.find(tag: (PreferenceManager).toString());

//   final SchoolRepository _schoolRepository =
//       Get.find(tag: (SchoolRepository).toString());

//   final ClassroomsRepository _classroomsRepository =
//       Get.find(tag: (ClassroomsRepository).toString());

//   HDTRefreshController hdtRefreshController = HDTRefreshController();

//   int sortName = 0;
//   int sortStatus = 1;
//   bool isAscending = true;
//   late int sortType = sortName;

//   // User user = User();

//   @override
//   void onInit() {
//     // user.initData(100);
//     super.onInit();
//   }

//   @override
//   void onReady() {
//     super.onReady();
//   }

//   final pagingController = PagingController<TokenResponse>();

//   void testing() async {
//     print('=================== TESTING ==========================');
//     // if (!pagingController.canLoadNextPage()) return;
//     // pagingController.isLoadingPage = true;

//     // /// GET/classroom
//     // ClassroomDetailsResponse classroomsData =
//     //     await _classroomsRepository.getClassrooms();
//     // print(classroomsData.crmName);

//     // /// POST/classroom
//     // ClassroomDetailsResponse classroomsData =
//     //     await _classroomsRepository.createClassroom('My Classroom',
//     //         '2018-05-20', '2018-06-20', '2018-06-20', '2018-07-20', 5);
//     // print(classroomsData.crmName);

//     // /// POST/classroom/assign/course-credit
//     // ClassroomDetailsResponse classroomsData =
//     //     await _classroomsRepository.assignClassroomCourseCredit(1, 1);
//     // print(classroomsData.crmName);

//     // /// POST/classroom/schedule-lesson
//     // ClassroomDetailsResponse classroomsData = await _classroomsRepository
//     //     .classroomScheduleLesson("1", "20", "2018-06-20");
//     // print(classroomsData.crmName);

//     // /// POST/classroom/schedule/id
//     // ClassroomDetailsResponse classroomsData =
//     //     await _classroomsRepository.classroomUpdateSchedule(
//     //         1, "unit", "2", "3", "2022-01-4", "2022-01-05");
//     // print(classroomsData.crmName);

//     /// POST/classroom/reset-schedule/id
//     BaseResponse<ClassroomDetailsResponse> classroomsData =
//         await _classroomsRepository.classroomResetSchedule(1);
//     print(classroomsData.data.crmCourse);

//     // pagingController.isLoadingPage = false;
//   }
// }

// // ------------------------------------- SCHOOLS -------------------------------------
//     // /// GET/schools/homerooms
//     // HomeroomsResponse homeRoomsData =
//     //     await _schoolRepository.getSchoolsHomerooms();
//     // print(homeRoomsData.name);

//     // /// GET/schools/classrooms
//     // ClassroomsResponse classRoomsData =
//     //     await _schoolRepository.getSchoolsClassrooms();
//     // print(classRoomsData.name);

//     // /// GET/schools/teachers
//     // TeachersResponse teachersData = await _schoolRepository.getSchoolTeachers();
//     // print(teachersData.name);

//     // /// GET/schools/students
//     // StudentResponse studentsData = await _schoolRepository.getSchoolStudents();
//     // print(studentsData.name);

//     // /// GET/schools/online-students
//     // OnlineStudentsResponse onlineStudentsData =
//     //     await _schoolRepository.getOnlineStudents();
//     // print(onlineStudentsData.total);
// // ---------------------------------------------------------------------
>>>>>>> review
