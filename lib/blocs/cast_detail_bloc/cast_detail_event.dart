import 'package:freezed_annotation/freezed_annotation.dart';

part 'cast_detail_event.freezed.dart';

@freezed
abstract class CastDetailEvent with _$CastDetailEvent{
  const factory CastDetailEvent.fetchCastDetail(int movieId)=_CastDetailEvent;//freezed sinh ra 1 class private, nên phải dùng factory (vì chỉ factory trả về 1 instance private)
//fetchCastDetail là variant/kiểu event
}