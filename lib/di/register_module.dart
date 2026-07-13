import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../movie_api/movie_api.dart';

//Nơi đăng ký các thư viện ngoài
@module//dùng khi muốn đăng kí class của thư viện ngoài(ở đây là dio). Hiểu là cho phép đăng kí dependency từ bên thứ 3
abstract class RegisterModule{
  @lazySingleton
  Dio dio() => Dio();

  //phải khởi tạo hàm movieApi ở đây vì class MovieApi là 1 abstract class
  @lazySingleton
  MovieApi movieApi(Dio dio) => MovieApi(dio);
}