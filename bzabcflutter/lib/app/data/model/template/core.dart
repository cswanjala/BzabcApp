/// services.dart
///
/// Core data and state functions
///
library;

/// Note to new developer : Most screens (routes) have dynamic assets
/// loaded from the server via AssetCache - the purpose of this file
/// was to collect asset loading into one place.

import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:get/get.dart';

/// Each route has a bespoke controller with handling for loading
/// of network assets.  Subclass this for your route.
abstract class RouteController extends GetxController {
  Future? assetLoader;

  /// Calls the subclass loadAssets(), saving the Future for use
  /// in the route layout.
  void queueAssets(AssetCache assetCache) {
    assetLoader = loadAssets(assetCache);
  }

  Future loadAssets(AssetCache assetCache);
}
