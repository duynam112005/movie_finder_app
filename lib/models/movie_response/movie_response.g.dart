// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MovieResponse _$MovieResponseFromJson(Map<String, dynamic> json) =>
    _MovieResponse(
      page: (json['page'] as num?)?.toInt(),
      results:
          (json['results'] as List<dynamic>?)
              ?.map((e) => MovieEntity.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$MovieResponseToJson(_MovieResponse instance) =>
    <String, dynamic>{'page': instance.page, 'results': instance.results};
