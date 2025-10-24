//UML: mỗi đối tượng sẽ được coi là 1 thực thể (entity)
import 'package:json_annotation/json_annotation.dart';

part 'models_api.g.dart';

@JsonSerializable()
class MovieEntity {
  final int? id;
  final String? title;
  final String? overview;
  @JsonKey(name: 'poster_path')
  final String? posterPath;
  @JsonKey(name: 'backdrop_path')
  final String? backdropPath;
  @JsonKey(name: 'vote_average')
  final double? voteAverage;
  final String? character;
  @JsonKey(name: 'name')
  final String? nameActor;
  @JsonKey(name: 'profile_path')
  final String? profilePath;
  final List<GenreEntity>? genres;

  MovieEntity({
    this.id,
    this.title,
    this.posterPath,
    this.backdropPath,
    this.voteAverage,
    this.character,
    this.nameActor,
    this.profilePath,
    this.overview,
    this.genres,
  });

  factory MovieEntity.fromJson(Map<String, dynamic> json) => _$MovieEntityFromJson(json);

  Map<String, dynamic> toJson() => _$MovieEntityToJson(this);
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

@JsonSerializable()
class GenreEntity {
  final int? id;
  final String? name;

  GenreEntity({this.id, this.name});

  factory GenreEntity.fromJson(Map<String, dynamic> json) => _$GenreEntityFromJson(json);

  Map<String, dynamic> toJson() => _$GenreEntityToJson(this);
}
