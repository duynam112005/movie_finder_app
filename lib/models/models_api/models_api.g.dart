// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models_api.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MovieEntity _$MovieEntityFromJson(Map<String, dynamic> json) => MovieEntity(
  id: (json['id'] as num?)?.toInt(),
  title: json['title'] as String?,
  posterPath: json['poster_path'] as String?,
  backdropPath: json['backdrop_path'] as String?,
  voteAverage: (json['vote_average'] as num?)?.toDouble(),
  character: json['character'] as String?,
  nameActor: json['name'] as String?,
  profilePath: json['profile_path'] as String?,
  overview: json['overview'] as String?,
  genres: (json['genres'] as List<dynamic>?)
      ?.map((e) => GenreEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MovieEntityToJson(MovieEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'overview': instance.overview,
      'poster_path': instance.posterPath,
      'backdrop_path': instance.backdropPath,
      'vote_average': instance.voteAverage,
      'character': instance.character,
      'name': instance.nameActor,
      'profile_path': instance.profilePath,
      'genres': instance.genres,
    };

GenreEntity _$GenreEntityFromJson(Map<String, dynamic> json) => GenreEntity(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
);

Map<String, dynamic> _$GenreEntityToJson(GenreEntity instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};
