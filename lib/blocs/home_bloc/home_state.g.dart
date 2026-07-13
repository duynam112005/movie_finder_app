// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HomeState _$HomeStateFromJson(Map<String, dynamic> json) => _HomeState(
  loadingPopularStatus:
      $enumDecodeNullable(
        _$LoadingStatusEnumMap,
        json['loadingPopularStatus'],
      ) ??
      LoadingStatus.init,
  loadingUpcomingStatus:
      $enumDecodeNullable(
        _$LoadingStatusEnumMap,
        json['loadingUpcomingStatus'],
      ) ??
      LoadingStatus.init,
  moviesPopular: (json['moviesPopular'] as List<dynamic>?)
      ?.map((e) => MovieEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  moviesUpcoming: (json['moviesUpcoming'] as List<dynamic>?)
      ?.map((e) => MovieEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  errorPopular: json['errorPopular'] as String?,
  errorUpcoming: json['errorUpcoming'] as String?,
);

Map<String, dynamic> _$HomeStateToJson(
  _HomeState instance,
) => <String, dynamic>{
  'loadingPopularStatus': _$LoadingStatusEnumMap[instance.loadingPopularStatus],
  'loadingUpcomingStatus':
      _$LoadingStatusEnumMap[instance.loadingUpcomingStatus],
  'moviesPopular': instance.moviesPopular,
  'moviesUpcoming': instance.moviesUpcoming,
  'errorPopular': instance.errorPopular,
  'errorUpcoming': instance.errorUpcoming,
};

const _$LoadingStatusEnumMap = {
  LoadingStatus.init: 'init',
  LoadingStatus.loading: 'loading',
  LoadingStatus.success: 'success',
  LoadingStatus.failure: 'failure',
  LoadingStatus.loadingMore: 'loadingMore',
};
