import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:movie_finder_app/ui/pages/home_page/home_page.dart';
import 'package:path_provider/path_provider.dart';
import 'di/injection.dart';

class MyApp{
  // hàm init cho toàn bộ dependencies và storage
  static Future<Widget> initApp() async{
    WidgetsFlutterBinding.ensureInitialized();

    // tạo bộ nhớ cho hydrated
    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: kIsWeb
          ? HydratedStorageDirectory.web
          : HydratedStorageDirectory((await getTemporaryDirectory()).path),
    );

    //Khởi tạo DI
    await configureDependencies();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}