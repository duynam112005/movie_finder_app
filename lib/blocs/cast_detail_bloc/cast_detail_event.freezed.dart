// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cast_detail_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CastDetailEvent {

 int get movieId;
/// Create a copy of CastDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CastDetailEventCopyWith<CastDetailEvent> get copyWith => _$CastDetailEventCopyWithImpl<CastDetailEvent>(this as CastDetailEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CastDetailEvent&&(identical(other.movieId, movieId) || other.movieId == movieId));
}


@override
int get hashCode => Object.hash(runtimeType,movieId);

@override
String toString() {
  return 'CastDetailEvent(movieId: $movieId)';
}


}

/// @nodoc
abstract mixin class $CastDetailEventCopyWith<$Res>  {
  factory $CastDetailEventCopyWith(CastDetailEvent value, $Res Function(CastDetailEvent) _then) = _$CastDetailEventCopyWithImpl;
@useResult
$Res call({
 int movieId
});




}
/// @nodoc
class _$CastDetailEventCopyWithImpl<$Res>
    implements $CastDetailEventCopyWith<$Res> {
  _$CastDetailEventCopyWithImpl(this._self, this._then);

  final CastDetailEvent _self;
  final $Res Function(CastDetailEvent) _then;

/// Create a copy of CastDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? movieId = null,}) {
  return _then(_self.copyWith(
movieId: null == movieId ? _self.movieId : movieId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CastDetailEvent].
extension CastDetailEventPatterns on CastDetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CastDetailEvent value)?  fetchCastDetail,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CastDetailEvent() when fetchCastDetail != null:
return fetchCastDetail(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CastDetailEvent value)  fetchCastDetail,}){
final _that = this;
switch (_that) {
case _CastDetailEvent():
return fetchCastDetail(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CastDetailEvent value)?  fetchCastDetail,}){
final _that = this;
switch (_that) {
case _CastDetailEvent() when fetchCastDetail != null:
return fetchCastDetail(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int movieId)?  fetchCastDetail,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CastDetailEvent() when fetchCastDetail != null:
return fetchCastDetail(_that.movieId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int movieId)  fetchCastDetail,}) {final _that = this;
switch (_that) {
case _CastDetailEvent():
return fetchCastDetail(_that.movieId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int movieId)?  fetchCastDetail,}) {final _that = this;
switch (_that) {
case _CastDetailEvent() when fetchCastDetail != null:
return fetchCastDetail(_that.movieId);case _:
  return null;

}
}

}

/// @nodoc


class _CastDetailEvent implements CastDetailEvent {
  const _CastDetailEvent(this.movieId);
  

@override final  int movieId;

/// Create a copy of CastDetailEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CastDetailEventCopyWith<_CastDetailEvent> get copyWith => __$CastDetailEventCopyWithImpl<_CastDetailEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CastDetailEvent&&(identical(other.movieId, movieId) || other.movieId == movieId));
}


@override
int get hashCode => Object.hash(runtimeType,movieId);

@override
String toString() {
  return 'CastDetailEvent.fetchCastDetail(movieId: $movieId)';
}


}

/// @nodoc
abstract mixin class _$CastDetailEventCopyWith<$Res> implements $CastDetailEventCopyWith<$Res> {
  factory _$CastDetailEventCopyWith(_CastDetailEvent value, $Res Function(_CastDetailEvent) _then) = __$CastDetailEventCopyWithImpl;
@override @useResult
$Res call({
 int movieId
});




}
/// @nodoc
class __$CastDetailEventCopyWithImpl<$Res>
    implements _$CastDetailEventCopyWith<$Res> {
  __$CastDetailEventCopyWithImpl(this._self, this._then);

  final _CastDetailEvent _self;
  final $Res Function(_CastDetailEvent) _then;

/// Create a copy of CastDetailEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? movieId = null,}) {
  return _then(_CastDetailEvent(
null == movieId ? _self.movieId : movieId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
