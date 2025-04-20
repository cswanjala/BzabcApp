import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/widget/flipping_transform_switch.dart';
import 'package:bzabcflutter/app/data/model/parents/parent_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_response.dart';
import 'package:bzabcflutter/app/modules/list_of_parent_and_student/controllers/list_parent_and_student_controller.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';
import 'package:flutter/material.dart';

class ListOfParentAndStudentViewContainer extends AppWidgetState {
<<<<<<< HEAD
  const ListOfParentAndStudentViewContainer({Key? key}) : super(key: key);
=======
  const ListOfParentAndStudentViewContainer({super.key});
>>>>>>> review

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    ListOfParentAndStudentController controller =
        Get.find<ListOfParentAndStudentController>();
    return SizedBox(
      height: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Expanded(
          //   flex: 1,
          //   child: FlippingSwitch(
          //     color: AppColors.colorPrimary,
          //     backgroundColor: AppColors.darkBlue,
          //     leftLabel: AppStrings.students.tr,
          //     rightLabel: AppStrings.teachers.tr,
          //     width:ScreenHelpers.isMobile ? 50.w : 60.w,
          //     height:ScreenHelpers.isMobile ? 54 : 64,
          //     onChanged: (value) {
          //       if (value) {
          //         Future.delayed(Duration(milliseconds: 1000)).then((value) {
          //           // Get.toNamed(Routes.DashboardNav);
          //         });
          //       } else {
          //         Future.delayed(Duration(milliseconds: 1000)).then((value) {
          //           // Get.toNamed(Routes.WhoIsLearning);
          //         });
          //       }
          //     },
          //   ),
          // ),
          Center(
            child: FlippingTransformSwitch(
              color: AppColors.lightGreyColor,
              backgroundColor: AppColors.colorPrimaryGreen,
              leftLabel: AppStrings.students.tr,
              rightLabel: AppStrings.teachers.tr,
              width:ScreenHelpers.isMobile ? 350 : 400,
              height:ScreenHelpers.isMobile ? 50 : 82,
              workAsNavigator: false,
              onChanged: (value) {
                controller.showStudentsTab.value = !value;
                controller.changeListTab(controller.showStudentsTab.value);
              },
            ),
          ),
          Expanded(
            flex: 3,
            child: SizedBox(
              height: double.infinity,
              width: double.infinity,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Obx(() {
                      return SizedBox(
                        width: double.infinity,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: controller.showStudentsTab.value
                              ? buildStudentDataTable(controller)
                              : buildTeacherDataTable(controller),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  DataTable buildStudentDataTable(ListOfParentAndStudentController controller) {
    return DataTable(
        showCheckboxColumn: false,
        dataTextStyle: const TextStyle(color: Colors.white),
        headingTextStyle: TextStyle(
            color: Colors.grey.shade400,
            fontWeight: FontWeight.bold,
            fontSize: 18),
        columnSpacing:ScreenHelpers.isMobile ? 12 : 24,
        horizontalMargin: 18,
        // minWidth: 600,
        columns: [
          const DataColumn(
            label: Text('#'),
          ),
          DataColumn(
            label: Text(AppStrings.username.tr),
          ),
          DataColumn(
            label: Text(AppStrings.firstName.tr),
          ),
          DataColumn(
            label: Text(AppStrings.lastName.tr),
          ),
          const DataColumn(
            label: Text('Homeroom'),
            numeric: true,
          ),
          DataColumn(
            label: Text(AppStrings.email.tr),
          ),
          const DataColumn(
            label: Text('Actions'),
          ),
        ],
        rows: List<DataRow>.generate(controller.studentsList.length, (index) {
          StudentResponse studentResponse =
              controller.studentsList[index] as StudentResponse;
          return DataRow(cells: [
            DataCell(
              Text((index + 1).toString()),
            ),
            DataCell(
              Text((studentResponse.username)),
            ),
            DataCell(
              Text((studentResponse.firstName)),
            ),
            DataCell(
              Text((studentResponse.lastName ?? '')),
            ),
            DataCell(
              Text((studentResponse.homeroomName ?? '')),
            ),
            DataCell(
              Text((studentResponse.email ?? '')),
            ),
            const DataCell(
              Text('login'),
            ),
          ]);
        }));
  }

  DataTable buildTeacherDataTable(ListOfParentAndStudentController controller) {
    return DataTable(
        showCheckboxColumn: false,
        dataTextStyle: const TextStyle(color: Colors.white),
        headingTextStyle: TextStyle(
            color: Colors.grey.shade400,
            fontWeight: FontWeight.bold,
            fontSize: 18),
        columnSpacing:ScreenHelpers.isMobile ? 12 : 24,
        horizontalMargin: 18,
        // minWidth: 600,
        columns: [
          const DataColumn(
            label: Text('#'),
          ),
          DataColumn(
            label: Text(AppStrings.username.tr),
          ),
          DataColumn(
            label: Text(AppStrings.firstName.tr),
          ),
          DataColumn(
            label: Text(AppStrings.lastName.tr),
          ),
          DataColumn(
            label: Text(AppStrings.email.tr),
          ),
          const DataColumn(
            label: Text('Students'),
            numeric: true,
          ),
          const DataColumn(
            label: Text('Actions'),
          ),
        ],
        rows: List<DataRow>.generate(controller.parentsList.length, (index) {
          ParentResponse parentResponse =
              controller.parentsList[index] as ParentResponse;
          return DataRow(cells: [
            DataCell(
              Text((index + 1).toString()),
            ),
            DataCell(
              Text((parentResponse.username ?? '')),
            ),
            DataCell(
              Text((parentResponse.firstName ?? '')),
            ),
            DataCell(
              Text((parentResponse.lastName ?? '')),
            ),
            DataCell(
              Text((parentResponse.email ?? '')),
            ),
            DataCell(
              Text((parentResponse.students.toString())),
            ),
            const DataCell(
              Text('edit'),
            ),
          ]);
        }));
  }
}
