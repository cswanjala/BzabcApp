import 'package:bzabcflutter/app/core/utils/pusher_utils.dart';
import 'package:bzabcflutter/app/core/utils/system_sounds.dart';
import 'package:bzabcflutter/app/data/local/db/assetcache.dart';
import 'package:get/get.dart';

initServices() async {
  /// AssetCache for loading our assets from our hosting
  await Get.putAsync(() async => AssetCache().init());

  /// SystemSounds for app's built-in sounds.
  await Get.putAsync(() async => SystemSounds().init());

  await Get.putAsync(() async => PusherUtils().init());
}
