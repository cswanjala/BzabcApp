import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/modules/list_of_parent_and_student/controllers/list_parent_and_student_controller.dart';
import 'package:bzabcflutter/app/modules/list_of_parent_and_student/widget/list_parent_and_student_view_container.dart';
import 'package:flutter/material.dart';

class ListOfParentAndStudentView
    extends BaseView<ListOfParentAndStudentController> {
  ListOfParentAndStudentView({super.key});

  @override
  Widget body(BuildContext context) {
    return const ListOfParentAndStudentViewContainer();
  }

  // @override
  // String? appBarText() {
  //   return "ListOfTeachersAndStudentsss";R
  // }

  // @override
  // bool safeArea() {
  //   return true;
  // }

  // @override
  // bool resizeToAvoidBottomInset() {
  //   return true;
  // }
}
