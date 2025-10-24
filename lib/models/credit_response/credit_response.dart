import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:movie_finder_app/models/models_api/models_api.dart';

part 'credit_response.freezed.dart';

part 'credit_response.g.dart';

@freezed
abstract class CreditResponse with _$CreditResponse {
  factory CreditResponse({List<MovieEntity>? cast}) = _CreditResponse;

  factory CreditResponse.fromJson(Map<String, dynamic> json) => _$CreditResponseFromJson(json);
}
