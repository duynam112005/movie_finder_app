// UML: mỗi đối tượng sẽ được coi là 1 thực thể (entity)
import 'package:freezed_annotation/freezed_annotation.dart';

import '../genres_entity/genres_entity.dart';

part 'movie_entity.freezed.dart';

part 'movie_entity.g.dart';

@freezed
abstract class MovieEntity with _$MovieEntity {
  const factory MovieEntity({
    int? id,
    String? title,
    String? overview,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'backdrop_path') String? backdropPath,
    @JsonKey(name: 'vote_average') double? voteAverage,
    String? character,
    @JsonKey(name: 'name') String? nameActor,
    @JsonKey(name: 'profile_path') String? profilePath,
    List<GenreEntity>? genres,
  }) = _MovieEntity;

  factory MovieEntity.fromJson(Map<String, dynamic> json) => _$MovieEntityFromJson(json);
}

extension MovieImageUrl on MovieEntity {
  String get fullBackDropUrl => backdropPath != null
      ? "https://image.tmdb.org/t/p/w500$backdropPath"
      : 'https://i.pinimg.com/736x/24/3b/5a/243b5a0db0031c6753485e5f884bd164.jpg';

  String get fullPosterUrl => posterPath != null
      ? "https://image.tmdb.org/t/p/w500$posterPath"
      : 'https://i.pinimg.com/736x/24/3b/5a/243b5a0db0031c6753485e5f884bd164.jpg';

  String get fullProfileImage => profilePath != null
      ? "https://image.tmdb.org/t/p/w500$profilePath"
      : "https://dummyimage.com/500x750/cccccc/000000.png&text=No+Image";
}

extension GenresName on MovieEntity {
  List<String> get genresName => genres != null && genres!.isNotEmpty
      ? genres!.map((g) => g.name).whereType<String>().toList()
      : [];
}
