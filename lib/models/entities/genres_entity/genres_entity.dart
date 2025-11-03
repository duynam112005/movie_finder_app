import 'package:freezed_annotation/freezed_annotation.dart';

part 'genres_entity.freezed.dart';
part 'genres_entity.g.dart';

@freezed
abstract class GenreEntity with _$GenreEntity {
  const factory GenreEntity({
    int? id,
    String? name,
  }) = _GenreEntity;

  factory GenreEntity.fromJson(Map<String, dynamic> json) =>
      _$GenreEntityFromJson(json);
}