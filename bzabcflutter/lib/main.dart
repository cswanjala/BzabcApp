import 'package:bzabcflutter/app/gravitybrain.dart';
import 'package:bzabcflutter/flavors/init_db.dart';
import 'package:bzabcflutter/flavors/init_services.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '/flavors/build_config.dart';
import '/flavors/env_config.dart';
import '/flavors/environment.dart';

void main() async {
  // We need this for technical framework reason
  WidgetsFlutterBinding.ensureInitialized();

  await initDb();

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

  EnvConfig config = EnvConfig(
    appName: "Bzabc School App",
    baseUrl: "https://api.gravitybrain.com/1.0",
    pusherAPI: '8e6b7b90711c72e76633',
    pusherCluster: 'us2',
    shouldCollectCrashLog: !kDebugMode,
  );

  BuildConfig.instantiate(
    envType: kDebugMode ? Environment.development : Environment.production,
    envConfig: config,
  );

  await initServices();

  // runApp(Simulate());
  runApp(const GravityBrain());

}
