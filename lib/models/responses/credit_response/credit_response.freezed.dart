// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credit_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreditResponse {

 List<MovieEntity>? get cast;
/// Create a copy of CreditResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditResponseCopyWith<CreditResponse> get copyWith => _$CreditResponseCopyWithImpl<CreditResponse>(this as CreditResponse, _$identity);

  /// Serializes this CreditResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditResponse&&const DeepCollectionEquality().equals(other.cast, cast));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(cast));

@override
String toString() {
  return 'CreditResponse(cast: $cast)';
}


}

/// @nodoc
abstract mixin class $CreditResponseCopyWith<$Res>  {
  factory $CreditResponseCopyWith(CreditResponse value, $Res Function(CreditResponse) _then) = _$CreditResponseCopyWithImpl;
@useResult
$Res call({
 List<MovieEntity>? cast
});




}
/// @nodoc
class _$CreditResponseCopyWithImpl<$Res>
    implements $CreditResponseCopyWith<$Res> {
  _$CreditResponseCopyWithImpl(this._self, this._then);

  final CreditResponse _self;
  final $Res Function(CreditResponse) _then;

/// Create a copy of CreditResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cast = freezed,}) {
  return _then(_self.copyWith(
cast: freezed == cast ? _self.cast : cast // ignore: cast_nullable_to_non_nullable
as List<MovieEntity>?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreditResponse].
extension CreditResponsePatterns on CreditResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreditResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreditResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreditResponse value)  $default,){
final _that = this;
switch (_that) {
case _CreditResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreditResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CreditResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MovieEntity>? cast)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreditResponse() when $default != null:
return $default(_that.cast);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MovieEntity>? cast)  $default,) {final _that = this;
switch (_that) {
case _CreditResponse():
return $default(_that.cast);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MovieEntity>? cast)?  $default,) {final _that = this;
switch (_that) {
case _CreditResponse() when $default != null:
return $default(_that.cast);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreditResponse implements CreditResponse {
   _CreditResponse({final  List<MovieEntity>? cast}): _cast = cast;
  factory _CreditResponse.fromJson(Map<String, dynamic> json) => _$CreditResponseFromJson(json);

 final  List<MovieEntity>? _cast;
@override List<MovieEntity>? get cast {
  final value = _cast;
  if (value == null) return null;
  if (_cast is EqualUnmodifiableListView) return _cast;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of CreditResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditResponseCopyWith<_CreditResponse> get copyWith => __$CreditResponseCopyWithImpl<_CreditResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreditResponse&&const DeepCollectionEquality().equals(other._cast, _cast));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_cast));

@override
String toString() {
  return 'CreditResponse(cast: $cast)';
}


}

/// @nodoc
abstract mixin class _$CreditResponseCopyWith<$Res> implements $CreditResponseCopyWith<$Res> {
  factory _$CreditResponseCopyWith(_CreditResponse value, $Res Function(_CreditResponse) _then) = __$CreditResponseCopyWithImpl;
@override @useResult
$Res call({
 List<MovieEntity>? cast
});




}
/// @nodoc
class __$CreditResponseCopyWithImpl<$Res>
    implements _$CreditResponseCopyWith<$Res> {
  __$CreditResponseCopyWithImpl(this._self, this._then);

  final _CreditResponse _self;
  final $Res Function(_CreditResponse) _then;

/// Create a copy of CreditResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cast = freezed,}) {
  return _then(_CreditResponse(
cast: freezed == cast ? _self._cast : cast // ignore: cast_nullable_to_non_nullable
as List<MovieEntity>?,
  ));
}


}

// dart format on
