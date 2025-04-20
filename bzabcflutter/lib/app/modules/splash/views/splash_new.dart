// import 'package:bzabcflutter/app/routes/app_pages.dart';
// import 'package:bzabcflutter/data/app_constants.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:rive/rive.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class Splash extends StatelessWidget {
//   late Helper helper;
//   bool isInit = false;

//   @override
//   Widget build(BuildContext context) {
//     if (!isInit) {
//       isInit = true;
//       helper = Helper(context);
//     }
//     return Scaffold(
//       backgroundColor: Color(0xFF030f59),
//       body: helper.buildBody(),
//     );
//   }
// }

// class Helper {
//   BuildContext context;
//   //Language language;
//   late SharedPreferences preferences;
//   int count = 1;
//   bool isRemember = false, isSettingsLoaded = false, isFeaturesLoaded = false;

//   Helper(this.context) {
//     //language = Language(false);
//     SharedPreferences.getInstance().then((value) {
//       preferences = value;
//       Future.delayed(Duration(milliseconds: 5500), () {
//         Navigator.pushNamedAndRemoveUntil(
//             context, Routes.Landing, (Route<dynamic> route) => false);
//       });
//     });
//   }

//   Widget buildBody() {
//     return Stack(
//       children: <Widget>[
//         Container(
//           height: MediaQuery.of(context).size.height,
//           width: MediaQuery.of(context).size.width,
//           //child: RiveAnimation.asset('assets/images/bzabctv_logo.riv', fit: BoxFit.cover,),
//           child: RiveAnimation.asset(
//             RiveFiles.bzabc_chrome_no_bg,
//             fit: BoxFit.cover,
//           ),
//         ),
//         /*Center(
//           child: Container(
//               width: MediaQuery.of(context).size.width,
//               //height: MediaQuery.of(context).size.height,
//               child: Center(
//                 child: CircularProgressIndicator(
//                     valueColor:
//                     new AlwaysStoppedAnimation<Color>(Theme.of(context).accentColor)),
//               )),
//         ),*/
//       ],
//     );
//   }
// }
