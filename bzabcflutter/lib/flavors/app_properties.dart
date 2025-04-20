/// app_properties.dart
///
/// Purpose:
/// contains data object, to be contained in GetX, providing information
/// about device capabilities and "static" app configuration.
///
library;

//import 'package:catcher/catcher.dart';

import 'package:flutter/foundation.dart';

import 'package:get/get.dart';

class ApplicationProperties extends GetxService {
  double displayWidth = 0.0;
  double displayHeight = 0.0;

<<<<<<< HEAD
  /// don't just calculate a value, quantize it into buckets please
  double aspect = 1.0;

  ///  make this reflect the device dpi, at least roughly
=======
  /// : don't just calculate a value, quantize it into buckets please
  double aspect = 1.0;

  /// : make this reflect the device dpi, at least roughly
>>>>>>> review
  double resolutionScale = 1.0;

  // // The error handler
  // Catcher? _catcher;

  @override
  void onInit() {
    super.onInit();
    displayWidth = Get.width;
    displayHeight = Get.height;
    aspect = displayWidth / displayHeight;

<<<<<<< HEAD
    ///  use Get.context.isPhone() and isTablet()
=======
    /// : use Get.context.isPhone() and isTablet()
>>>>>>> review

    resolutionScale = 1.0;

//    _catcher = Catcher.getInstance();
  }

  /// If in Production, silently report this error.
  bool reportError(dynamic error, {dynamic stackTrace}) {
    //   ReportMode? reportMode;
    //   List<ReportHandler>? handlers;

    // Report this error only in Production
    bool reportError = !kDebugMode; //&& _catcher != null;

    if (reportError) {
      //
//      final releaseConfig = _catcher?.releaseConfig;

      // reportMode = releaseConfig?.reportMode;
      //
      // handlers = releaseConfig?.handlers;
      //
      // // There has to be handlers??
      // reportError = handlers != null;

      if (reportError) {
        //
/*        _catcher?.updateConfig(
            releaseConfig: CatcherOptions(SilentReportMode(), handlers));

        Catcher.reportCheckedError(error, stackTrace);

        if (reportMode != null) {
          _catcher?.updateConfig(
            releaseConfig: CatcherOptions(reportMode, handlers),
          );
        }
   */
      }
    }
    return reportError;
  }
}

/// Copypaste here as a reminder to Colin

/*
Future<void> main() async {
  await initServices(); /// AWAIT SERVICES INITIALIZATION.
  runApp(SomeApp());
}

/// Is a smart move to make your Services intiialize before you run the Flutter app.
/// as you can control the execution flow (maybe you need to load some Theme configuration,
/// apiKey, language defined by the User... so load SettingService before running ApiService.
/// so GetMaterialApp() doesnt have to rebuild, and takes the values directly.
void initServices() async {
  print('starting services ...');
  /// Here is where you put get_storage, hive, shared_pref initialization.
  /// or moor connection, or whatever that's async.
  await Get.putAsync(() => DbService().init());
  await Get.putAsync(SettingsService()).init();
  print('All services started...');
}

class DbService extends GetxService {
  Future<DbService> init() async {
    print('$runtimeType delays 2 sec');
    await 2.delay();
    print('$runtimeType ready!');
    return this;
  }
}

class SettingsService extends GetxService {
  void init() async {
    print('$runtimeType delays 1 sec');
    await 1.delay();
    print('$runtimeType ready!');
  }
}

 */
