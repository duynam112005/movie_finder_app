import 'package:injectable/injectable.dart';
import 'package:movie_finder_app/models/credit_response/credit_response.dart';
import 'package:movie_finder_app/models/models_api/models_api.dart';
import 'package:movie_finder_app/models/movie_response/movie_response.dart';

import '../movie_api/movie_api.dart';

@lazySingleton
class MovieRepository {
  final MovieApi movieApi;

  MovieRepository(this.movieApi);

  Future<MovieResponse> fetchPopular() async {
    final response = await movieApi.getMoviePopular('en-US', 1);
    return response;
  }

  Future<MovieResponse> fetchUpcoming() async {
    final response = await movieApi.getMovieUpcoming('en-US', 1);
    return response;
  }

  Future<MovieEntity> fetchDetail(int movieId) async {
    final response = await movieApi.getMovieDetail(movieId, 'en-US');
    return response;
  }

  Future<CreditResponse> fetchCredit(int movieId) async {
    final response = await movieApi.getCreditCast(movieId, 'en-US');
    return response;
  }
}
