import 'package:injectable/injectable.dart';
import '../models/entities/movie_entity/movie_entity.dart';
import '../models/responses/credit_response/credit_response.dart';
import '../models/responses/movie_response/movie_response.dart';
import '../movie_api/movie_api.dart';

abstract class MovieRepository {
  Future<MovieResponse> fetchPopular();

  Future<MovieResponse> fetchUpcoming();

  Future<MovieEntity> fetchDetail(int movieId);

  Future<CreditResponse> fetchCredit(int movieId);
}

@LazySingleton(as: MovieRepository)
class MovieRepositoryImpl extends MovieRepository {
  final MovieApi movieApi;

  MovieRepositoryImpl(this.movieApi);

  @override
  Future<MovieResponse> fetchPopular() async {
    final response = await movieApi.getMoviePopular('en-US', 1);
    return response;
  }

  @override
  Future<MovieResponse> fetchUpcoming() async {
    final response = await movieApi.getMovieUpcoming('en-US', 1);
    return response;
  }

  @override
  Future<MovieEntity> fetchDetail(int movieId) async {
    final response = await movieApi.getMovieDetail(movieId, 'en-US');
    return response;
  }

  @override
  Future<CreditResponse> fetchCredit(int movieId) async {
    final response = await movieApi.getCreditCast(movieId, 'en-US');
    return response;
  }
}


