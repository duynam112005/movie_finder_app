import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:movie_finder_app/models/entities/movie_entity/movie_entity.dart';
import 'package:movie_finder_app/models/enums/loading_status.dart';

import '../../models/responses/credit_response/credit_response.dart';

part 'cast_detail_state.freezed.dart';
part 'cast_detail_state.g.dart';

@freezed
abstract class CastDetailState with _$CastDetailState {
  const factory CastDetailState({
    @Default(LoadingStatus.init) LoadingStatus? loadingStatus,
    List<MovieEntity>? castDetail,
    String? error,
  })=_CastDetailState;

  factory CastDetailState.fromJson(Map<String,dynamic> json) => _$CastDetailStateFromJson(json);//dùng hydrated_bloc để lư trữ trạng thái
}