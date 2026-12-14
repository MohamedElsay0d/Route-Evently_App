import 'package:evently_app/app/app.dart';
import 'package:evently_app/core/services/shared_preference_service.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await SharedpreferencesService.init();
  runApp(const EventApp());
}
