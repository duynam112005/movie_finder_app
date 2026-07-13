import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:movie_finder_app/models/entities/movie_entity/movie_entity.dart';
import 'package:movie_finder_app/models/enums/loading_status.dart';
import '../../models/responses/movie_response/movie_response.dart';

part 'home_state.freezed.dart';
part 'home_state.g.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(LoadingStatus.init) LoadingStatus? loadingPopularStatus,
    @Default(LoadingStatus.init) LoadingStatus? loadingUpcomingStatus,
    List<MovieEntity>? moviesPopular,
    List<MovieEntity>? moviesUpcoming,
    String? errorPopular,
    String? errorUpcoming,
  }) = _HomeState;

  factory HomeState.fromJson(Map<String, dynamic> json) => _$HomeStateFromJson(json);//dùng Hydrated_bloc để lưu trữ trạng thái
}
