import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:movie_finder_app/models/enums/loading_status.dart';
import '../../models/responses/movie_response/movie_response.dart';

part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(LoadingStatus.init) LoadingStatus? loadingStatus,
    MovieResponse? movie,
    String? error,
  }) = _HomeState;

}
