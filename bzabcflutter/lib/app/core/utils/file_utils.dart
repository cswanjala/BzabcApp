import 'dart:convert';
import 'dart:io';

import 'dart:math';
import 'package:http/http.dart' as http;

import 'package:path_provider/path_provider.dart';

class FileUtils {
  Future<File> urlToFile(String imageUrl) async {
// generate random number.
    var rng = Random();
// get temporary directory of device.
    Directory tempDir = await getTemporaryDirectory();
// get temporary path from temporary directory.
    String tempPath = tempDir.path;
// create a new file in temporary path with random file name.

    File file = File(tempPath +
        (rng.nextInt(100)).toString() +
        "." +
        imageUrl.split('.').last);
// call http.get method and pass imageUrl into it to get response.
    http.Response response = await http.get(Uri.parse(imageUrl));
// write bodyBytes received in response to file.
    await file.writeAsBytes(response.bodyBytes);
// now return the file which is created with random name in
// temporary directory and image bytes from response is written to // that file.
    return file;
  }

  Future<String> writeFile(String image, {String ext = '.svg'}) async {
    final decodedBytes = base64Decode(image);
    final directory = await getApplicationDocumentsDirectory();
    var fileImg = File('${directory.path}/' +
        DateTime.now().millisecondsSinceEpoch.toString() +
        ext);
    fileImg.writeAsBytesSync(List.from(decodedBytes));
    return fileImg.path;
  }
}
