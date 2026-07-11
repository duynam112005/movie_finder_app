import 'package:freezed_annotation/freezed_annotation.dart';
import '../../entities/movie_entity/movie_entity.dart';

part 'movie_response.freezed.dart';

part 'movie_response.g.dart';

@freezed
abstract class MovieResponse with _$MovieResponse {
  factory MovieResponse({int? page, @Default([]) List<MovieEntity> results}) = _MovieResponse;

  factory MovieResponse.fromJson(Map<String, dynamic> json) => _$MovieResponseFromJson(json);
}
