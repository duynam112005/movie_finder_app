import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:movie_finder_app/models/enums/loading_status.dart';
import 'package:movie_finder_app/models/models_api/models_api.dart';

part 'movie_detail_state.freezed.dart';

@freezed
abstract class MovieDetailState with _$MovieDetailState {
  const factory MovieDetailState({
    @Default(LoadingStatus.init) LoadingStatus? loadingStatus,
    MovieEntity? moviesDetail,
    String? error,
  }) = _MovieDetailState;
}
