
import 'package:dio/dio.dart' hide Headers;
import 'package:movie_finder_app/models/credit_response/credit_response.dart';
import 'package:movie_finder_app/models/movie_response/movie_response.dart';
import 'package:movie_finder_app/models/models_api/models_api.dart';
import 'package:retrofit/retrofit.dart';

part 'movie_api.g.dart';

@RestApi(baseUrl: "https://api.themoviedb.org/3/movie")
abstract class MovieApi {
  factory MovieApi(Dio dio, {String? baseUrl}) = _MovieApi;

  @GET("/popular")
  @Headers(<String, dynamic>{
    'Accept': 'application/json',
    'Authorization': 'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJmZmNhYWNjYThjYzIzMWM0YzJkMDc1ZGJhMTZkM2Q2MiIsInN1YiI6IjVmODM4YzJhOTVjMGFmMDAzOTdkZjU3ZSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.LPPQ2_7C3rBT4BPC4c3F2SShBkgpyFeS4X20k2oEUO4',
  })
  Future<MovieResponse> getMoviePopular(
      @Query('language') String language,//@Query dùng để thêm tham số vào url. ?key=value&key2=value2... ?language
      @Query('page') int page//&page
      );

  @GET("/upcoming")
  @Headers(<String, dynamic>{
    'Accept': 'application/json',
    'Authorization': 'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJmZmNhYWNjYThjYzIzMWM0YzJkMDc1ZGJhMTZkM2Q2MiIsInN1YiI6IjVmODM4YzJhOTVjMGFmMDAzOTdkZjU3ZSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.LPPQ2_7C3rBT4BPC4c3F2SShBkgpyFeS4X20k2oEUO4',
  })
  Future<MovieResponse> getMovieUpcoming(
      @Query('language') String language,
      @Query('page') int page
      );

  @GET('/{movieId}')
  @Headers(<String, dynamic>{
    'Accept': 'application/json',
    'Authorization': 'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJmZmNhYWNjYThjYzIzMWM0YzJkMDc1ZGJhMTZkM2Q2MiIsInN1YiI6IjVmODM4YzJhOTVjMGFmMDAzOTdkZjU3ZSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.LPPQ2_7C3rBT4BPC4c3F2SShBkgpyFeS4X20k2oEUO4',
  })
  Future<MovieEntity> getMovieDetail(
      @Path('movieId') int movieId,//dùng để thay thế biến động
      @Query('language') String language
      );

  @GET('/{movieId}/credits')
  @Headers(<String, dynamic>{
    'Accept': 'application/json',
    'Authorization': 'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJmZmNhYWNjYThjYzIzMWM0YzJkMDc1ZGJhMTZkM2Q2MiIsInN1YiI6IjVmODM4YzJhOTVjMGFmMDAzOTdkZjU3ZSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.LPPQ2_7C3rBT4BPC4c3F2SShBkgpyFeS4X20k2oEUO4',
  })
  Future<CreditResponse> getCreditCast(
      @Path('movieId') int movieId,
      @Query('language') String language
      );
}


