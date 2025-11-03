import 'package:dio/dio.dart';
import 'package:movie_finder_app/core/api_constants.dart';

//tạo Dio có cấu hình sẵn như này
// class DioClient{
//   static final Dio _dio = Dio(
//     BaseOptions(
//       baseUrl: ApiConstants.baseUrl,
//       connectTimeout: const Duration(seconds: 10),
//       receiveTimeout: const Duration(seconds: 10),
//       responseType: ResponseType.json,
//       headers: {
//         'Accept': 'application/json',
//         'Authorization': 'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJmZmNhYWNjYThjYzIzMWM0YzJkMDc1ZGJhMTZkM2Q2MiIsInN1YiI6IjVmODM4YzJhOTVjMGFmMDAzOTdkZjU3ZSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.LPPQ2_7C3rBT4BPC4c3F2SShBkgpyFeS4X20k2oEUO4',
//       }
//     )
//   );
//   static Dio get instance => _dio; //bất cứ khi nào muốn gọi ở đâu th chỉ cần dùng DioClient.instance
// }

class DioClient {
  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        responseType: ResponseType.json,
        headers: {
          'Authorization': ApiConstants.bearerToken,
          'Accept': 'application/json'
        },
      ),
    );

    // optional logging
    dio.interceptors.add(LogInterceptor(responseBody: true));
    print('✅ [Dio Base Headers]: ${dio.options.headers}');


    return dio;
  }

  static final Dio instance = create();
}
