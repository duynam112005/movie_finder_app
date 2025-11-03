import 'package:freezed_annotation/freezed_annotation.dart';
import '../../entities/movie_entity/movie_entity.dart';

part 'credit_response.freezed.dart';
part 'credit_response.g.dart';

@freezed
abstract class CreditResponse with _$CreditResponse {
  factory CreditResponse({List<MovieEntity>? cast}) = _CreditResponse;

  factory CreditResponse.fromJson(Map<String, dynamic> json) => _$CreditResponseFromJson(json);
}
