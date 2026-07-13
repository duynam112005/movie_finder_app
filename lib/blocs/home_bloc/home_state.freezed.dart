// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomeState {

 LoadingStatus? get loadingPopularStatus; LoadingStatus? get loadingUpcomingStatus; List<MovieEntity>? get moviesPopular; List<MovieEntity>? get moviesUpcoming; String? get errorPopular; String? get errorUpcoming;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);

  /// Serializes this HomeState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&(identical(other.loadingPopularStatus, loadingPopularStatus) || other.loadingPopularStatus == loadingPopularStatus)&&(identical(other.loadingUpcomingStatus, loadingUpcomingStatus) || other.loadingUpcomingStatus == loadingUpcomingStatus)&&const DeepCollectionEquality().equals(other.moviesPopular, moviesPopular)&&const DeepCollectionEquality().equals(other.moviesUpcoming, moviesUpcoming)&&(identical(other.errorPopular, errorPopular) || other.errorPopular == errorPopular)&&(identical(other.errorUpcoming, errorUpcoming) || other.errorUpcoming == errorUpcoming));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,loadingPopularStatus,loadingUpcomingStatus,const DeepCollectionEquality().hash(moviesPopular),const DeepCollectionEquality().hash(moviesUpcoming),errorPopular,errorUpcoming);

@override
String toString() {
  return 'HomeState(loadingPopularStatus: $loadingPopularStatus, loadingUpcomingStatus: $loadingUpcomingStatus, moviesPopular: $moviesPopular, moviesUpcoming: $moviesUpcoming, errorPopular: $errorPopular, errorUpcoming: $errorUpcoming)';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 LoadingStatus? loadingPopularStatus, LoadingStatus? loadingUpcomingStatus, List<MovieEntity>? moviesPopular, List<MovieEntity>? moviesUpcoming, String? errorPopular, String? errorUpcoming
});




}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadingPopularStatus = freezed,Object? loadingUpcomingStatus = freezed,Object? moviesPopular = freezed,Object? moviesUpcoming = freezed,Object? errorPopular = freezed,Object? errorUpcoming = freezed,}) {
  return _then(_self.copyWith(
loadingPopularStatus: freezed == loadingPopularStatus ? _self.loadingPopularStatus : loadingPopularStatus // ignore: cast_nullable_to_non_nullable
as LoadingStatus?,loadingUpcomingStatus: freezed == loadingUpcomingStatus ? _self.loadingUpcomingStatus : loadingUpcomingStatus // ignore: cast_nullable_to_non_nullable
as LoadingStatus?,moviesPopular: freezed == moviesPopular ? _self.moviesPopular : moviesPopular // ignore: cast_nullable_to_non_nullable
as List<MovieEntity>?,moviesUpcoming: freezed == moviesUpcoming ? _self.moviesUpcoming : moviesUpcoming // ignore: cast_nullable_to_non_nullable
as List<MovieEntity>?,errorPopular: freezed == errorPopular ? _self.errorPopular : errorPopular // ignore: cast_nullable_to_non_nullable
as String?,errorUpcoming: freezed == errorUpcoming ? _self.errorUpcoming : errorUpcoming // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoadingStatus? loadingPopularStatus,  LoadingStatus? loadingUpcomingStatus,  List<MovieEntity>? moviesPopular,  List<MovieEntity>? moviesUpcoming,  String? errorPopular,  String? errorUpcoming)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.loadingPopularStatus,_that.loadingUpcomingStatus,_that.moviesPopular,_that.moviesUpcoming,_that.errorPopular,_that.errorUpcoming);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoadingStatus? loadingPopularStatus,  LoadingStatus? loadingUpcomingStatus,  List<MovieEntity>? moviesPopular,  List<MovieEntity>? moviesUpcoming,  String? errorPopular,  String? errorUpcoming)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.loadingPopularStatus,_that.loadingUpcomingStatus,_that.moviesPopular,_that.moviesUpcoming,_that.errorPopular,_that.errorUpcoming);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoadingStatus? loadingPopularStatus,  LoadingStatus? loadingUpcomingStatus,  List<MovieEntity>? moviesPopular,  List<MovieEntity>? moviesUpcoming,  String? errorPopular,  String? errorUpcoming)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.loadingPopularStatus,_that.loadingUpcomingStatus,_that.moviesPopular,_that.moviesUpcoming,_that.errorPopular,_that.errorUpcoming);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeState implements HomeState {
  const _HomeState({this.loadingPopularStatus = LoadingStatus.init, this.loadingUpcomingStatus = LoadingStatus.init, final  List<MovieEntity>? moviesPopular, final  List<MovieEntity>? moviesUpcoming, this.errorPopular, this.errorUpcoming}): _moviesPopular = moviesPopular,_moviesUpcoming = moviesUpcoming;
  factory _HomeState.fromJson(Map<String, dynamic> json) => _$HomeStateFromJson(json);

@override@JsonKey() final  LoadingStatus? loadingPopularStatus;
@override@JsonKey() final  LoadingStatus? loadingUpcomingStatus;
 final  List<MovieEntity>? _moviesPopular;
@override List<MovieEntity>? get moviesPopular {
  final value = _moviesPopular;
  if (value == null) return null;
  if (_moviesPopular is EqualUnmodifiableListView) return _moviesPopular;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<MovieEntity>? _moviesUpcoming;
@override List<MovieEntity>? get moviesUpcoming {
  final value = _moviesUpcoming;
  if (value == null) return null;
  if (_moviesUpcoming is EqualUnmodifiableListView) return _moviesUpcoming;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? errorPopular;
@override final  String? errorUpcoming;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&(identical(other.loadingPopularStatus, loadingPopularStatus) || other.loadingPopularStatus == loadingPopularStatus)&&(identical(other.loadingUpcomingStatus, loadingUpcomingStatus) || other.loadingUpcomingStatus == loadingUpcomingStatus)&&const DeepCollectionEquality().equals(other._moviesPopular, _moviesPopular)&&const DeepCollectionEquality().equals(other._moviesUpcoming, _moviesUpcoming)&&(identical(other.errorPopular, errorPopular) || other.errorPopular == errorPopular)&&(identical(other.errorUpcoming, errorUpcoming) || other.errorUpcoming == errorUpcoming));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,loadingPopularStatus,loadingUpcomingStatus,const DeepCollectionEquality().hash(_moviesPopular),const DeepCollectionEquality().hash(_moviesUpcoming),errorPopular,errorUpcoming);

@override
String toString() {
  return 'HomeState(loadingPopularStatus: $loadingPopularStatus, loadingUpcomingStatus: $loadingUpcomingStatus, moviesPopular: $moviesPopular, moviesUpcoming: $moviesUpcoming, errorPopular: $errorPopular, errorUpcoming: $errorUpcoming)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 LoadingStatus? loadingPopularStatus, LoadingStatus? loadingUpcomingStatus, List<MovieEntity>? moviesPopular, List<MovieEntity>? moviesUpcoming, String? errorPopular, String? errorUpcoming
});




}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadingPopularStatus = freezed,Object? loadingUpcomingStatus = freezed,Object? moviesPopular = freezed,Object? moviesUpcoming = freezed,Object? errorPopular = freezed,Object? errorUpcoming = freezed,}) {
  return _then(_HomeState(
loadingPopularStatus: freezed == loadingPopularStatus ? _self.loadingPopularStatus : loadingPopularStatus // ignore: cast_nullable_to_non_nullable
as LoadingStatus?,loadingUpcomingStatus: freezed == loadingUpcomingStatus ? _self.loadingUpcomingStatus : loadingUpcomingStatus // ignore: cast_nullable_to_non_nullable
as LoadingStatus?,moviesPopular: freezed == moviesPopular ? _self._moviesPopular : moviesPopular // ignore: cast_nullable_to_non_nullable
as List<MovieEntity>?,moviesUpcoming: freezed == moviesUpcoming ? _self._moviesUpcoming : moviesUpcoming // ignore: cast_nullable_to_non_nullable
as List<MovieEntity>?,errorPopular: freezed == errorPopular ? _self.errorPopular : errorPopular // ignore: cast_nullable_to_non_nullable
as String?,errorUpcoming: freezed == errorUpcoming ? _self.errorUpcoming : errorUpcoming // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
