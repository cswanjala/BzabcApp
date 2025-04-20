import 'package:flutter_cache_manager/flutter_cache_manager.dart';

CacheManager cacheConfig(String key, int duration) {
  return CacheManager(
    Config(
      key,
      stalePeriod: Duration(days: duration),
      maxNrOfCacheObjects: 20,
      repo: JsonCacheInfoRepository(databaseName: key),
      // fileSystem: IOFileSystem(key),
      fileService: HttpFileService(),
    ),
  );
}
