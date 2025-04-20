import 'package:bzabcflutter/app/data/local/db/local_data_source_impl.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:get/instance_manager.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

Future<void> initDb() async {
  final documentDirectory = await getApplicationDocumentsDirectory();
  Hive.init(documentDirectory.path);
  Hive
    ..initFlutter()
    ..registerAdapter(UserResponseAdapter())
    ..registerAdapter(RolesAdapter())
    ..registerAdapter(TypeCountAdapter())
    ..registerAdapter(UserRewardAdapter());

  final Box userResponseBox = await Hive.openBox(userResponseBoxConst);

  Get.put<Box>(userResponseBox, tag: userResponseBoxConst);
}
