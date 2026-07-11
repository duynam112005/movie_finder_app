// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreditResponse _$CreditResponseFromJson(Map<String, dynamic> json) =>
    _CreditResponse(
      cast: (json['cast'] as List<dynamic>?)
          ?.map((e) => MovieEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CreditResponseToJson(_CreditResponse instance) =>
    <String, dynamic>{'cast': instance.cast};
