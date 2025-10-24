// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cast_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CastDetailState {

 LoadingStatus? get loadingStatus; CreditResponse? get castDetail; String? get error;
/// Create a copy of CastDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CastDetailStateCopyWith<CastDetailState> get copyWith => _$CastDetailStateCopyWithImpl<CastDetailState>(this as CastDetailState, _$identity);

  /// Serializes this CastDetailState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CastDetailState&&(identical(other.loadingStatus, loadingStatus) || other.loadingStatus == loadingStatus)&&(identical(other.castDetail, castDetail) || other.castDetail == castDetail)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,loadingStatus,castDetail,error);

@override
String toString() {
  return 'CastDetailState(loadingStatus: $loadingStatus, castDetail: $castDetail, error: $error)';
}


}

/// @nodoc
abstract mixin class $CastDetailStateCopyWith<$Res>  {
  factory $CastDetailStateCopyWith(CastDetailState value, $Res Function(CastDetailState) _then) = _$CastDetailStateCopyWithImpl;
@useResult
$Res call({
 LoadingStatus? loadingStatus, CreditResponse? castDetail, String? error
});


$CreditResponseCopyWith<$Res>? get castDetail;

}
/// @nodoc
class _$CastDetailStateCopyWithImpl<$Res>
    implements $CastDetailStateCopyWith<$Res> {
  _$CastDetailStateCopyWithImpl(this._self, this._then);

  final CastDetailState _self;
  final $Res Function(CastDetailState) _then;

/// Create a copy of CastDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingStatus = freezed,Object? castDetail = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
loadingStatus: freezed == loadingStatus ? _self.loadingStatus : loadingStatus // ignore: cast_nullable_to_non_nullable
as LoadingStatus?,castDetail: freezed == castDetail ? _self.castDetail : castDetail // ignore: cast_nullable_to_non_nullable
as CreditResponse?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of CastDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreditResponseCopyWith<$Res>? get castDetail {
    if (_self.castDetail == null) {
    return null;
  }

  return $CreditResponseCopyWith<$Res>(_self.castDetail!, (value) {
    return _then(_self.copyWith(castDetail: value));
  });
}
}


/// Adds pattern-matching-related methods to [CastDetailState].
extension CastDetailStatePatterns on CastDetailState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CastDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CastDetailState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CastDetailState value)  $default,){
final _that = this;
switch (_that) {
case _CastDetailState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CastDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _CastDetailState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoadingStatus? loadingStatus,  CreditResponse? castDetail,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CastDetailState() when $default != null:
return $default(_that.loadingStatus,_that.castDetail,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoadingStatus? loadingStatus,  CreditResponse? castDetail,  String? error)  $default,) {final _that = this;
switch (_that) {
case _CastDetailState():
return $default(_that.loadingStatus,_that.castDetail,_that.error);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoadingStatus? loadingStatus,  CreditResponse? castDetail,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _CastDetailState() when $default != null:
return $default(_that.loadingStatus,_that.castDetail,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CastDetailState implements CastDetailState {
  const _CastDetailState({this.loadingStatus = LoadingStatus.init, this.castDetail, this.error});
  factory _CastDetailState.fromJson(Map<String, dynamic> json) => _$CastDetailStateFromJson(json);

@override@JsonKey() final  LoadingStatus? loadingStatus;
@override final  CreditResponse? castDetail;
@override final  String? error;

/// Create a copy of CastDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CastDetailStateCopyWith<_CastDetailState> get copyWith => __$CastDetailStateCopyWithImpl<_CastDetailState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CastDetailStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CastDetailState&&(identical(other.loadingStatus, loadingStatus) || other.loadingStatus == loadingStatus)&&(identical(other.castDetail, castDetail) || other.castDetail == castDetail)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,loadingStatus,castDetail,error);

@override
String toString() {
  return 'CastDetailState(loadingStatus: $loadingStatus, castDetail: $castDetail, error: $error)';
}


}

/// @nodoc
abstract mixin class _$CastDetailStateCopyWith<$Res> implements $CastDetailStateCopyWith<$Res> {
  factory _$CastDetailStateCopyWith(_CastDetailState value, $Res Function(_CastDetailState) _then) = __$CastDetailStateCopyWithImpl;
@override @useResult
$Res call({
 LoadingStatus? loadingStatus, CreditResponse? castDetail, String? error
});


@override $CreditResponseCopyWith<$Res>? get castDetail;

}
/// @nodoc
class __$CastDetailStateCopyWithImpl<$Res>
    implements _$CastDetailStateCopyWith<$Res> {
  __$CastDetailStateCopyWithImpl(this._self, this._then);

  final _CastDetailState _self;
  final $Res Function(_CastDetailState) _then;

/// Create a copy of CastDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingStatus = freezed,Object? castDetail = freezed,Object? error = freezed,}) {
  return _then(_CastDetailState(
loadingStatus: freezed == loadingStatus ? _self.loadingStatus : loadingStatus // ignore: cast_nullable_to_non_nullable
as LoadingStatus?,castDetail: freezed == castDetail ? _self.castDetail : castDetail // ignore: cast_nullable_to_non_nullable
as CreditResponse?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CastDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreditResponseCopyWith<$Res>? get castDetail {
    if (_self.castDetail == null) {
    return null;
  }

  return $CreditResponseCopyWith<$Res>(_self.castDetail!, (value) {
    return _then(_self.copyWith(castDetail: value));
  });
}
}

// dart format on
