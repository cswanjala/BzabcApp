// /// route_template.dart
// ///

// // Flutter core imports
// import 'package:bzabcflutter/app/core/values/config.dart';
// import 'package:flutter/material.dart';

// // Pub.dev things
// import 'package:get/get.dart';

// // BZAbc imports
//
// import 'package:bzabcflutter/data/core.dart';

// /// Template for app route
// ///

// class ThisRouteController extends RouteController {
//   final String dummy;

//   /// Constructor must parse its data and make a list of
//   /// assets to be loaded.
//   ThisRouteController() : this.dummy = "Dummy String";

//   @override
//   Future loadAssets(AssetCache assetCache) async {
//     // TODO: implement loadAssets
//     throw UnimplementedError();
//   }
// }

// class RouteBinding implements Bindings {
//   @override
//   void dependencies() {
//     /// Create the controller for this route
//     ThisRouteController routeController = ThisRouteController();
//     // RouteController routeController = RouteController.fromJson(Get.arguments);

//     /// Store it in GetX
//     Get.put(routeController);

//     /// Queue loading of route assets.
//     routeController.queueAssets(Get.find<AssetCache>());
//   }
// }

// class RouteTemplate extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     ThisRouteController routeController = Get.find();

//     /// RouteController will have the assetLoader field, optionally unused.
//     Future myLoad = routeController.assetLoader!;

//     return Screen(
//       loadFuture: myLoad,
//       background: StaticAssets.bg_sunburst,
//     );
//   }
// }
