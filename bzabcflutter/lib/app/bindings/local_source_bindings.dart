import 'package:bzabcflutter/app/constants/app_prefs.dart';
import 'package:bzabcflutter/app/data/local/db/local_data_source.dart';
import 'package:bzabcflutter/app/data/local/db/local_data_source_impl.dart';
import 'package:get/get.dart';

import '/app/data/local/preference/preference_manager.dart';
import '/app/data/local/preference/preference_manager_impl.dart';

class LocalSourceBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PreferenceManager>(
      () => PreferenceManagerImpl(),
      tag: (PreferenceManager).toString(),
      fenix: true,
    );

    Get.lazyPut<LocalDataSource>(
      () => LocalDataSourceImpl(),
      tag: (LocalDataSource).toString(),
      fenix: true,
    );

    Get.putAsync(
      () async => AppPreferences.init(),
      tag: (AppPreferences).toString(),
    );
  }
}
