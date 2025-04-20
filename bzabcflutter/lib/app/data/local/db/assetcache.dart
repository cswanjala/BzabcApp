/// assetcache.dart
///
/// Local data caching of assets.
///
library;

import 'dart:collection';
import 'dart:io';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

import 'package:path_provider/path_provider.dart';

/// AssetCache
///
/// Usage: add assets to the cache by "Key", which
/// is the URL of the asset.
class AssetCache extends GetxService {
  static const imageDir = "images";
  static const movieDir = "movies";
  static const soundDir = "sounds";
  static const riveDir = "rives";

  HashMap images = HashMap<String, String>();
  HashMap movies = HashMap<String, String>();
  HashMap sounds = HashMap<String, String>();
  HashMap rives = HashMap<String, String>();

  String basePath = "/";

  AssetCache();

  /// Initialize the cache.
  Future<AssetCache> init() async {
    var baseDir = await getTemporaryDirectory();
    basePath = baseDir.absolute.path;
    Directory(path.join(basePath, "images")).createSync();
    Directory(path.join(basePath, "movies")).createSync();
    Directory(path.join(basePath, "sounds")).createSync();
    Directory(path.join(basePath, riveDir)).createSync();
    return this;
  }

  /// Check for init
  bool isInitialized() {
    return (basePath != "/");
  }

  String keyToFile(String key) {
    return _keyToFilename(key);
  }

  /// Get the filename of a sound, downloading it if required.
  Future<String> fetchSound(String soundKey) async {
<<<<<<< HEAD
    var filename;

=======
    dynamic filename;
>>>>>>> review

    /// ensure it's https
    soundKey = soundKey.replaceAll("http://", "https://");

    /// Get filename for the asset
    filename = path.join(basePath, soundDir, _keyToFilename(soundKey));

    /// Register it in the hashmap
    sounds[soundKey] = filename;

    /// Check if it already exists
    if (File(filename).existsSync()) {
      Duration duration =
          File(filename).lastModifiedSync().difference(DateTime.now());
      if (duration.inDays >= 30) {
        // re-cache the sound.
        File(filename).deleteSync();
        await _downloadSound(soundKey, filename);
      }

<<<<<<< HEAD
    } else {
=======
      /// Already downloaded
    } else {
      /// load it
>>>>>>> review

      await _downloadSound(soundKey, filename);
    }
    return filename;
  }

  _downloadSound(soundKey, filename) async {
    var uri = Uri.parse(soundKey);
    var file = File(filename);
    http.Response response = await http.get(uri);
    await file.writeAsBytes(response.bodyBytes, flush: true);
  }

  /// Get the filename of an image, downloading it if required.
  Future<String> fetchImage(String imageKey) async {
    dynamic filename;

    /// ensure it's https
    imageKey = imageKey.replaceAll("http://", "https://");

    /// Get filename for the asset
    filename = path.join(basePath, imageDir, _keyToFilename(imageKey));

    /// Register it in the hashmap
    images[imageKey] = filename;

    /// Check if it already exists
    if (File(filename).existsSync()) {
      /// Already downloaded

      Duration duration =
          File(filename).lastModifiedSync().difference(DateTime.now());
      if (duration.inDays >= 30) {
        // re-cache the sound.
        File(filename).deleteSync();
        await _downloadImage(imageKey, filename);
      }
<<<<<<< HEAD

=======
>>>>>>> review
    } else {
      /// download and save to file cache it
      _downloadImage(imageKey, filename);
    }
    return filename;
  }

  _downloadImage(imageKey, filename) async {
    var uri = Uri.parse(imageKey);
    var file = File(filename);
    http.Response response = await http.get(uri);
    await file.writeAsBytes(response.bodyBytes, flush: true);
  }

  /// Get the filename of a movie, downloading it if required.
  Future<String> fetchMovie(String movieKey) async {
    dynamic filename;

    /// ensure it's https
    movieKey = movieKey.replaceAll("http://", "https://");

    /// Get filename for the asset
    filename = path.join(basePath, movieDir, _keyToFilename(movieKey));

    /// Register it in the hashmap
    movies[movieKey] = filename;

    /// Check if it already exists
    if (File(filename).existsSync()) {
      /// Already downloaded
    } else {
      /// load it
      var uri = Uri.parse(movieKey);
      var file = File(filename);
      http.Response response = await http.get(uri);
      await file.writeAsBytes(response.bodyBytes, flush: true);
    }
    return filename;
  }

  /// Get the filename of a cached movie, or throw exception
  String findMovie(String movieKey) {
    if (movieKey == "") {
      throw AssetNotFoundException();
    }
    movieKey = movieKey.replaceAll("http://", "https://");
    var filename = movies[movieKey];
    if (filename == null) {
      throw AssetNotFoundException();
    }
    return filename;
  }

  /// Find an image resource by URL
  ///
  /// throws: AssetNotFoundException
  /// returns: local device filename
  String findImage(String imageKey) {
    imageKey = imageKey.replaceAll("http://", "https://");
    var filename = images[imageKey];
    if (filename == null) {
      throw AssetNotFoundException();
    }
    return filename;
  }

  /// Get the filename of a cached sound, or throw exception
  String findSound(String soundKey) {
    soundKey = soundKey.replaceAll("http://", "https://");
    var filename = sounds[soundKey];

    if (filename == null) {
      throw AssetNotFoundException();
    }
    return filename;
  }

  String _keyToFilename(String key) {
    var segments = Uri.parse(key).pathSegments;
    var mypath = '';
    for (var seg in segments) {
      mypath += "_" + seg;
    }
    return mypath;
  }

  Future loadBundle(AssetBundleSpec bundleSpec) async {
    await Future.forEach(bundleSpec.images, (String element) async {
      await fetchImage(element);
    });
    await Future.forEach(bundleSpec.sounds, (String element) async {
      await fetchSound(element);
    });
    await Future.forEach(bundleSpec.movies, (String element) async {
      await fetchMovie(element);
    });
    await Future.forEach(bundleSpec.rives, (String element) async {
      await fetchRive(element);
    });
  }

  Future<String> fetchRive(String riveKey) async {
    dynamic filename;

    /// ensure it's https
    riveKey = riveKey.replaceAll("http://", "https://");

    /// Get filename for the asset
    filename = path.join(basePath, riveDir, _keyToFilename(riveKey));

    /// Register it in the hashmap
    rives[riveKey] = filename;

    /// Check if it already exists
    if (File(filename).existsSync()) {
      /// Already downloaded

      Duration duration =
          File(filename).lastModifiedSync().difference(DateTime.now());
<<<<<<< HEAD

=======
>>>>>>> review
      if (duration.inDays >= 30) {
        // re-cache the Rive file.
        File(filename).deleteSync();
        await _downloadRive(riveKey, filename);
      }
<<<<<<< HEAD

=======
>>>>>>> review
    } else {
      /// download and save to file cache it
      await _downloadRive(riveKey, filename);
    }
    return filename;
  }

  _downloadRive(riveKey, filename) async {
    var uri = Uri.parse(riveKey);
    var file = File(filename);
    http.Response response = await http.get(uri);
    await file.writeAsBytes(response.bodyBytes, flush: true);
  }

  String findRive(String riveKey) {
    riveKey = riveKey.replaceAll("http://", "https://");
    var filename = rives[riveKey];
    if (filename == null) {
      throw AssetNotFoundException();
    }
    return filename;
  }
} // End AssetCache

class AssetNotFoundException implements Exception {}

class AssetBundleSpec {
  List<String> images = [];
  List<String> sounds = [];
  List<String> movies = [];
  List<String> rives = [];

  String Function(String)? imageConvert;
  String Function(String)? soundConvert;
  String Function(String)? movieConvert;
  String Function(String)? riveConvert;

  AssetBundleSpec({
    this.imageConvert,
    this.soundConvert,
    this.movieConvert,
    this.riveConvert,
  });

  addImage(String assetName) {
    images.add(imageConvert != null ? imageConvert!(assetName) : assetName);
  }

  addSound(String assetName) {
    sounds.add(soundConvert != null ? soundConvert!(assetName) : assetName);
  }

  addMovie(String assetName) {
    movies.add(movieConvert != null ? movieConvert!(assetName) : assetName);
  }

  addRive(String assetName) {
    rives.add(riveConvert != null ? riveConvert!(assetName) : assetName);
  }
}
