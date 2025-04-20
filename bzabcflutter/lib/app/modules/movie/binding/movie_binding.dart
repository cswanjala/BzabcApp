import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/modules/movie/controllers/movie_controller.dart';

import 'package:get/get.dart';

class MovieBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MovieController>(
      () => MovieController(),
    );
    Get.lazyPut<AssetCache>(
      () => AssetCache(),
    );
  }
}
