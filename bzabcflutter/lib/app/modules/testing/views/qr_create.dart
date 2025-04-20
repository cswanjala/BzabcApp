// import 'package:flutter/material.dart';
// import 'package:qr_flutter/qr_flutter.dart';

// class CreateQRScreen extends StatefulWidget {
//   const CreateQRScreen({Key? key}) : super(key: key);

//   @override
//   State<CreateQRScreen> createState() => _CreateQRScreenState();
// }

// class _CreateQRScreenState extends State<CreateQRScreen> {
//   final textController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey,
//       body: Center(
//         child: SingleChildScrollView(
//           padding: EdgeInsets.all(24),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               QrImage(
//                 data: textController.text,
//                 size: 200.0,
//                 backgroundColor: Colors.white,
//               ),
//               SizedBox(
//                 height: 40,
//               ),
//               buildTextField(context),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget buildTextField(BuildContext context) {
//     return TextField(
//       controller: textController,
//       style: TextStyle(
//         color: Colors.white,
//         fontWeight: FontWeight.bold,
//         fontSize: 20,
//       ),
//       decoration: InputDecoration(
//           hintText: 'Enter the data',
//           hintStyle: TextStyle(color: Colors.white),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide(
//               color: Colors.white,
//             ),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide(
//               color: Colors.white,
//             ),
//           ),
//           suffixIcon: IconButton(
//             color: Theme.of(context).colorScheme.secondary,
//             icon: Icon(
//               Icons.done,
//               size: 30,
//             ),
//             onPressed: () {
//               setState(() {});
//             },
//           )),
//     );
//   }
// }
