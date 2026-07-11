// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movie_detail_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MovieDetailEvent {

 int get movieId;
/// Create a copy of MovieDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MovieDetailEventCopyWith<MovieDetailEvent> get copyWith => _$MovieDetailEventCopyWithImpl<MovieDetailEvent>(this as MovieDetailEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MovieDetailEvent&&(identical(other.movieId, movieId) || other.movieId == movieId));
}


@override
int get hashCode => Object.hash(runtimeType,movieId);

@override
String toString() {
  return 'MovieDetailEvent(movieId: $movieId)';
}


}

/// @nodoc
abstract mixin class $MovieDetailEventCopyWith<$Res>  {
  factory $MovieDetailEventCopyWith(MovieDetailEvent value, $Res Function(MovieDetailEvent) _then) = _$MovieDetailEventCopyWithImpl;
@useResult
$Res call({
 int movieId
});




}
/// @nodoc
class _$MovieDetailEventCopyWithImpl<$Res>
    implements $MovieDetailEventCopyWith<$Res> {
  _$MovieDetailEventCopyWithImpl(this._self, this._then);

  final MovieDetailEvent _self;
  final $Res Function(MovieDetailEvent) _then;

/// Create a copy of MovieDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? movieId = null,}) {
  return _then(_self.copyWith(
movieId: null == movieId ? _self.movieId : movieId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MovieDetailEvent].
extension MovieDetailEventPatterns on MovieDetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FetchMovieDetail value)?  fetchMovieDetail,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FetchMovieDetail() when fetchMovieDetail != null:
return fetchMovieDetail(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FetchMovieDetail value)  fetchMovieDetail,}){
final _that = this;
switch (_that) {
case _FetchMovieDetail():
return fetchMovieDetail(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FetchMovieDetail value)?  fetchMovieDetail,}){
final _that = this;
switch (_that) {
case _FetchMovieDetail() when fetchMovieDetail != null:
return fetchMovieDetail(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int movieId)?  fetchMovieDetail,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FetchMovieDetail() when fetchMovieDetail != null:
return fetchMovieDetail(_that.movieId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int movieId)  fetchMovieDetail,}) {final _that = this;
switch (_that) {
case _FetchMovieDetail():
return fetchMovieDetail(_that.movieId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int movieId)?  fetchMovieDetail,}) {final _that = this;
switch (_that) {
case _FetchMovieDetail() when fetchMovieDetail != null:
return fetchMovieDetail(_that.movieId);case _:
  return null;

}
}

}

/// @nodoc


class _FetchMovieDetail implements MovieDetailEvent {
  const _FetchMovieDetail(this.movieId);
  

@override final  int movieId;

/// Create a copy of MovieDetailEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchMovieDetailCopyWith<_FetchMovieDetail> get copyWith => __$FetchMovieDetailCopyWithImpl<_FetchMovieDetail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchMovieDetail&&(identical(other.movieId, movieId) || other.movieId == movieId));
}


@override
int get hashCode => Object.hash(runtimeType,movieId);

@override
String toString() {
  return 'MovieDetailEvent.fetchMovieDetail(movieId: $movieId)';
}


}

/// @nodoc
abstract mixin class _$FetchMovieDetailCopyWith<$Res> implements $MovieDetailEventCopyWith<$Res> {
  factory _$FetchMovieDetailCopyWith(_FetchMovieDetail value, $Res Function(_FetchMovieDetail) _then) = __$FetchMovieDetailCopyWithImpl;
@override @useResult
$Res call({
 int movieId
});




}
/// @nodoc
class __$FetchMovieDetailCopyWithImpl<$Res>
    implements _$FetchMovieDetailCopyWith<$Res> {
  __$FetchMovieDetailCopyWithImpl(this._self, this._then);

  final _FetchMovieDetail _self;
  final $Res Function(_FetchMovieDetail) _then;

/// Create a copy of MovieDetailEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? movieId = null,}) {
  return _then(_FetchMovieDetail(
null == movieId ? _self.movieId : movieId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
