// ///
// ///

// import 'package:bzabcflutter/app/core/values/app_strings.dart';
// import 'package:bzabcflutter/app/core/widget/textfields.dart';
// import 'package:bzabcflutter/app/data/remote/bzbackend_exception/bzbackend_service.dart';
// import 'package:bzabcflutter/app/routes/app_pages.dart';
// import 'package:flutter/material.dart';
// import 'package:functional_widget_annotation/functional_widget_annotation.dart';
// import 'package:get/get.dart';

// class AuthTest extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     TextEditingController userController =
//         Get.put(TextEditingController(), tag: "tuser");
//     TextEditingController passController =
//         Get.put(TextEditingController(), tag: 'tpass');

//     return Scaffold(
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           userField(),
//           passField(),
//           loginButton(),
//         ],
//       ),
//     );
//   }
// }

// @swidget
// Widget userField() {
//   return BzTextField(
//     isPassword: true,
//     labelText: "username",
//     icon: Icons.person,
//     controller: Get.find<TextEditingController>(tag: "tuser"),
//     validator: (value) {
//       if (value == null || value.isEmpty) {
//         return 'Username is required';
//       }
//     },
//   );
// }

// @swidget
// Widget passField() {
//   return BzTextField(
//     isPassword: true,
//     labelText: "password",
//     icon: Icons.lock,
//     controller: Get.find<TextEditingController>(tag: "tpass"),
//     validator: (value) {
//       if (value == null || value.isEmpty) {
//         return 'password is required';
//       }
//     },
//   );
// }

// @swidget
// Widget loginButton() {
//   return ElevatedButton(
//     child: Text(AppStrings.login.tr),
//     onPressed: () {
//       TextEditingController userController = Get.find(tag: "tuser");
//       TextEditingController passController = Get.find(tag: "tpass");

//       BzBackendService backendService = Get.find();

//       backendService
//           .authorize(
//         userController.text,
//         passController.text,
//       )
//           .then((i) {
//         return "";
//         //Get.toNamed('/mainnav');
//       }, onError: (Object e) {
//         var rc = (e as BzBackendException).httpResult;

//         return "Network responded: $rc";
//       }).then((v) {
//         if (v != null) Get.toNamed(Routes.Fail, arguments: v);

//         /// show error dialog
//         return v;
//       }).then((v) {
//         backendService.callMethodGet('1.0/students/my', null);

//         /*
//             backendService.callMethodPost(
//               '1.0/auth/student-login',
//               {
//                 "username": 'qtpie'
//               }
//             );

//              */
//       }).then((v) {
//         backendService.callMethodGet('1.0/students/my', null);
//       });
//     },
//   );
// }
