// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_detail_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MovieDetailState _$MovieDetailStateFromJson(Map<String, dynamic> json) =>
    _MovieDetailState(
      loadingStatus:
          $enumDecodeNullable(_$LoadingStatusEnumMap, json['loadingStatus']) ??
          LoadingStatus.init,
      moviesDetail: json['moviesDetail'] == null
          ? null
          : MovieEntity.fromJson(json['moviesDetail'] as Map<String, dynamic>),
      error: json['error'] as String?,
    );

Map<String, dynamic> _$MovieDetailStateToJson(_MovieDetailState instance) =>
    <String, dynamic>{
      'loadingStatus': _$LoadingStatusEnumMap[instance.loadingStatus],
      'moviesDetail': instance.moviesDetail,
      'error': instance.error,
    };

const _$LoadingStatusEnumMap = {
  LoadingStatus.init: 'init',
  LoadingStatus.loading: 'loading',
  LoadingStatus.success: 'success',
  LoadingStatus.failure: 'failure',
  LoadingStatus.loadingMore: 'loadingMore',
};
