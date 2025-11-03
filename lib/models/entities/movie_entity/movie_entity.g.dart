// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MovieEntity _$MovieEntityFromJson(Map<String, dynamic> json) => _MovieEntity(
  id: (json['id'] as num?)?.toInt(),
  title: json['title'] as String?,
  overview: json['overview'] as String?,
  posterPath: json['poster_path'] as String?,
  backdropPath: json['backdrop_path'] as String?,
  voteAverage: (json['vote_average'] as num?)?.toDouble(),
  character: json['character'] as String?,
  nameActor: json['name'] as String?,
  profilePath: json['profile_path'] as String?,
  genres: (json['genres'] as List<dynamic>?)
      ?.map((e) => GenreEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MovieEntityToJson(_MovieEntity instance) =>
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
