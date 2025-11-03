import 'package:flutter/material.dart';
import 'package:movie_finder_app/app.dart';

Future<void> main() async{
  final app = await MyApp.initApp();
  runApp(app);
}
