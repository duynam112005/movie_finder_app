// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HomeState _$HomeStateFromJson(Map<String, dynamic> json) => _HomeState(
  loadingStatus:
      $enumDecodeNullable(_$LoadingStatusEnumMap, json['loadingStatus']) ??
      LoadingStatus.init,
  movie: json['movie'] == null
      ? null
      : MovieResponse.fromJson(json['movie'] as Map<String, dynamic>),
  error: json['error'] as String?,
);

Map<String, dynamic> _$HomeStateToJson(_HomeState instance) =>
    <String, dynamic>{
      'loadingStatus': _$LoadingStatusEnumMap[instance.loadingStatus],
      'movie': instance.movie,
      'error': instance.error,
    };

const _$LoadingStatusEnumMap = {
  LoadingStatus.init: 'init',
  LoadingStatus.loading: 'loading',
  LoadingStatus.success: 'success',
  LoadingStatus.failure: 'failure',
  LoadingStatus.loadingMore: 'loadingMore',
};
