import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:movie_finder_app/models/enums/loading_status.dart';
import '../../models/entities/movie_entity/movie_entity.dart';

part 'movie_detail_state.freezed.dart';
part 'movie_detail_state.g.dart';

@freezed
abstract class MovieDetailState with _$MovieDetailState {
  const factory MovieDetailState({
    @Default(LoadingStatus.init) LoadingStatus? loadingStatus,
    MovieEntity? moviesDetail,
    String? error,
  }) = _MovieDetailState;

  factory MovieDetailState.fromJson(Map<String, dynamic> json) => _$MovieDetailStateFromJson(json);
}
