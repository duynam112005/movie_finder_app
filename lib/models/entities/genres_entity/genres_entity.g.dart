// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'genres_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GenreEntity _$GenreEntityFromJson(Map<String, dynamic> json) => _GenreEntity(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
);

Map<String, dynamic> _$GenreEntityToJson(_GenreEntity instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};
