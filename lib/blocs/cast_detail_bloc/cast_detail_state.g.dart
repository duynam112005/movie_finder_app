// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cast_detail_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CastDetailState _$CastDetailStateFromJson(Map<String, dynamic> json) =>
    _CastDetailState(
      loadingStatus:
          $enumDecodeNullable(_$LoadingStatusEnumMap, json['loadingStatus']) ??
          LoadingStatus.init,
      castDetail: (json['castDetail'] as List<dynamic>?)
          ?.map((e) => MovieEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      error: json['error'] as String?,
    );

Map<String, dynamic> _$CastDetailStateToJson(_CastDetailState instance) =>
    <String, dynamic>{
      'loadingStatus': _$LoadingStatusEnumMap[instance.loadingStatus],
      'castDetail': instance.castDetail,
      'error': instance.error,
    };

const _$LoadingStatusEnumMap = {
  LoadingStatus.init: 'init',
  LoadingStatus.loading: 'loading',
  LoadingStatus.success: 'success',
  LoadingStatus.failure: 'failure',
  LoadingStatus.loadingMore: 'loadingMore',
};
