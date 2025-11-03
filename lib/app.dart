import 'package:flutter/material.dart';
import 'package:movie_finder_app/ui/pages/home_page.dart';
import 'di/injection.dart';

class MyApp{
  // hàm init cho toàn bộ dependencies và storage
  static Future<Widget> initApp() async{
    WidgetsFlutterBinding.ensureInitialized();

    //Khởi tạo DI
    await configureDependencies();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}