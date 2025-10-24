import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../movie_api/movie_api.dart';

@module//dùng khi muốn đăng kí class của thư viện ngoài(ở đây là dio). Hiểu là cho phép đăng kí dependency từ bên thứ 3
abstract class RegisterModule{
  @lazySingleton
  Dio dio() => Dio();

  @lazySingleton
  MovieApi movieApi(Dio dio) => MovieApi(dio);
}