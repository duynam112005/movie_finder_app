import 'package:injectable/injectable.dart';
import '../models/entities/movie_entity/movie_entity.dart';
import '../models/responses/credit_response/credit_response.dart';
import '../models/responses/movie_response/movie_response.dart';
import '../movie_api/movie_api.dart';

abstract class MovieRepository {
  Future<List<MovieEntity>> fetchPopular();

  Future<List<MovieEntity>> fetchUpcoming();

  Future<MovieEntity> fetchDetail(int movieId);

  Future<List<MovieEntity>> fetchCredit(int movieId);
}

@LazySingleton(as: MovieRepository)
class MovieRepositoryImpl extends MovieRepository {
  final MovieApi movieApi;

  MovieRepositoryImpl(this.movieApi);

  @override
  Future<List<MovieEntity>> fetchPopular() async {
    final response = await movieApi.getMoviePopular('en-US', 1); //đây là dữ liệu thô từ API
    return response.results; //trả về List<MovieEntity> để trả cho Domain
  }

  @override
  Future<List<MovieEntity>> fetchUpcoming() async {
    final response = await movieApi.getMovieUpcoming('en-US', 1);
    return response.results;
  }

  @override
  Future<MovieEntity> fetchDetail(int movieId) async {
    final response = await movieApi.getMovieDetail(movieId, 'en-US');
    return response;
  }

  @override
  Future<List<MovieEntity>> fetchCredit(int movieId) async {
    final response = await movieApi.getCreditCast(movieId, 'en-US');
    return response.cast ?? [];
  }
}


