import 'package:injectable/injectable.dart';
import 'package:get_it/get_it.dart';
import 'package:movie_finder_app/di/injection.config.dart';

final sl = GetIt.instance; //tạo 1 service locator toàn cục để trỏ tẳng vào Instance duy nhâ của GetIt

@InjectableInit() //annotation báo cho generator tạo hàm init() trong file injection.configure
Future<void> configureDependencies() async => sl.init(); // hàm configureDependencies gọi sl.init() để đăng kí các class có annotation vào GetIt