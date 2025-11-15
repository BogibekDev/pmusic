import 'dart:convert';

import 'package:flutter/services.dart';

mixin AssetsLoader {
  static Future<dynamic> loadJsonData(String path) async {
    final String jsonString = await rootBundle.loadString(path);
    final dynamic jsonData = jsonDecode(jsonString);
    return jsonData;
  }
}
