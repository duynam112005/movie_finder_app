// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeEvent()';
}


}

/// @nodoc
class $HomeEventCopyWith<$Res>  {
$HomeEventCopyWith(HomeEvent _, $Res Function(HomeEvent) __);
}


/// Adds pattern-matching-related methods to [HomeEvent].
extension HomeEventPatterns on HomeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FetchMoviePopular value)?  fetchMoviePopular,TResult Function( _FetchMovieUpcoming value)?  fetchMovieUpcoming,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FetchMoviePopular() when fetchMoviePopular != null:
return fetchMoviePopular(_that);case _FetchMovieUpcoming() when fetchMovieUpcoming != null:
return fetchMovieUpcoming(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FetchMoviePopular value)  fetchMoviePopular,required TResult Function( _FetchMovieUpcoming value)  fetchMovieUpcoming,}){
final _that = this;
switch (_that) {
case _FetchMoviePopular():
return fetchMoviePopular(_that);case _FetchMovieUpcoming():
return fetchMovieUpcoming(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FetchMoviePopular value)?  fetchMoviePopular,TResult? Function( _FetchMovieUpcoming value)?  fetchMovieUpcoming,}){
final _that = this;
switch (_that) {
case _FetchMoviePopular() when fetchMoviePopular != null:
return fetchMoviePopular(_that);case _FetchMovieUpcoming() when fetchMovieUpcoming != null:
return fetchMovieUpcoming(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetchMoviePopular,TResult Function()?  fetchMovieUpcoming,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FetchMoviePopular() when fetchMoviePopular != null:
return fetchMoviePopular();case _FetchMovieUpcoming() when fetchMovieUpcoming != null:
return fetchMovieUpcoming();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetchMoviePopular,required TResult Function()  fetchMovieUpcoming,}) {final _that = this;
switch (_that) {
case _FetchMoviePopular():
return fetchMoviePopular();case _FetchMovieUpcoming():
return fetchMovieUpcoming();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetchMoviePopular,TResult? Function()?  fetchMovieUpcoming,}) {final _that = this;
switch (_that) {
case _FetchMoviePopular() when fetchMoviePopular != null:
return fetchMoviePopular();case _FetchMovieUpcoming() when fetchMovieUpcoming != null:
return fetchMovieUpcoming();case _:
  return null;

}
}

}

/// @nodoc


class _FetchMoviePopular implements HomeEvent {
  const _FetchMoviePopular();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchMoviePopular);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeEvent.fetchMoviePopular()';
}


}




/// @nodoc


class _FetchMovieUpcoming implements HomeEvent {
  const _FetchMovieUpcoming();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchMovieUpcoming);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeEvent.fetchMovieUpcoming()';
}


}




// dart format on
