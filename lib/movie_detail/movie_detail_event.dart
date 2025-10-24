import 'package:freezed_annotation/freezed_annotation.dart';

part 'movie_detail_event.freezed.dart';

@freezed
abstract class MovieDetailEvent with _$MovieDetailEvent {
  const factory MovieDetailEvent.fetchMovieDetail(int movieId) = _FetchMovieDetail;
}
