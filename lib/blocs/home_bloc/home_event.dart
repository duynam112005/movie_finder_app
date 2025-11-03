import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_event.freezed.dart';

@freezed
abstract class HomeEvent with _$HomeEvent {
  const factory HomeEvent.fetchMoviePopular() = _FetchMoviePopular;//event lấy dữ liệu movie popular

  const factory HomeEvent.fetchMovieUpcoming() = _FetchMovieUpcoming;//event lấy dữ liệu movie upcoming
}
