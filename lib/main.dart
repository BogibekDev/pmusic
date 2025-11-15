import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pmusic/app/app.dart';
import 'package:pmusic/core/local_storage/cache.dart';

Future<void> main() async {
  await initialize();

  runApp(const PMusicApp());
}

Future<void> initialize() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await Future.wait([AppCacheStorage.initialize()]);
}
