import 'package:bzabcflutter/app/modules/classroom_nav/controllers/classroom_nav_controller.dart';

import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:bzabcflutter/app/data/remote/profile_service.dart';
import 'package:get/get.dart';

class ClassroomNavBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(AssetCache());
    Get.put(ProfileService());
    Get.put(
      ClassroomNavController(
        Get.find<AssetCache>()
            .loadBundle(Get.find<ProfileService>().bundleSpec),
      ),
    );
  }
}
