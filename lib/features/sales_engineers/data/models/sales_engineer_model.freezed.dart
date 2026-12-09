// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sales_engineer_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SalesEngineerModel {

@JsonKey(name: 'id') int? get id;@JsonKey(name: 'name') String? get name;@JsonKey(name: 'username') String? get username;@JsonKey(name: 'user_type') String? get userType;@JsonKey(name: 'phone') String? get phone;@JsonKey(name: 'email') String? get email;@JsonKey(name: 'rating') double? get rating;@JsonKey(name: 'rating_average') double get ratingAverage;@JsonKey(name: 'ratings_count') int get ratingsCount;@JsonKey(name: 'address') String? get address;@JsonKey(name: 'latitude') String? get latitude;@JsonKey(name: 'longitude') String? get longitude;
/// Create a copy of SalesEngineerModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalesEngineerModelCopyWith<SalesEngineerModel> get copyWith => _$SalesEngineerModelCopyWithImpl<SalesEngineerModel>(this as SalesEngineerModel, _$identity);

  /// Serializes this SalesEngineerModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SalesEngineerModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesEngineerModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.userType, _this.userType) || other.userType == _this.userType)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.ratingAverage, _this.ratingAverage) || other.ratingAverage == _this.ratingAverage)&&(identical(other.ratingsCount, _this.ratingsCount) || other.ratingsCount == _this.ratingsCount)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SalesEngineerModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.username,_this.userType,_this.phone,_this.email,_this.rating,_this.ratingAverage,_this.ratingsCount,_this.address,_this.latitude,_this.longitude);
}

@override
String toString() {
  final _this = this as SalesEngineerModel;
  return 'SalesEngineerModel(id: ${_this.id}, name: ${_this.name}, username: ${_this.username}, userType: ${_this.userType}, phone: ${_this.phone}, email: ${_this.email}, rating: ${_this.rating}, ratingAverage: ${_this.ratingAverage}, ratingsCount: ${_this.ratingsCount}, address: ${_this.address}, latitude: ${_this.latitude}, longitude: ${_this.longitude})';
}


}

/// @nodoc
abstract mixin class $SalesEngineerModelCopyWith<$Res>  {
  factory $SalesEngineerModelCopyWith(SalesEngineerModel value, $Res Function(SalesEngineerModel) _then) = _$SalesEngineerModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') int? id,@JsonKey(name: 'name') String? name,@JsonKey(name: 'username') String? username,@JsonKey(name: 'user_type') String? userType,@JsonKey(name: 'phone') String? phone,@JsonKey(name: 'email') String? email,@JsonKey(name: 'rating') double? rating,@JsonKey(name: 'rating_average') double ratingAverage,@JsonKey(name: 'ratings_count') int ratingsCount,@JsonKey(name: 'address') String? address,@JsonKey(name: 'latitude') String? latitude,@JsonKey(name: 'longitude') String? longitude
});




}
/// @nodoc
class _$SalesEngineerModelCopyWithImpl<$Res>
    implements $SalesEngineerModelCopyWith<$Res> {
  _$SalesEngineerModelCopyWithImpl(this._self, this._then);

  final SalesEngineerModel _self;
  final $Res Function(SalesEngineerModel) _then;

/// Create a copy of SalesEngineerModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? username = freezed,Object? userType = freezed,Object? phone = freezed,Object? email = freezed,Object? rating = freezed,Object? ratingAverage = null,Object? ratingsCount = null,Object? address = freezed,Object? latitude = freezed,Object? longitude = freezed,}) {
  return _then(SalesEngineerModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,userType: freezed == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,ratingAverage: null == ratingAverage ? _self.ratingAverage : ratingAverage // ignore: cast_nullable_to_non_nullable
as double,ratingsCount: null == ratingsCount ? _self.ratingsCount : ratingsCount // ignore: cast_nullable_to_non_nullable
as int,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SalesEngineerModel].
extension SalesEngineerModelPatterns on SalesEngineerModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SalesEngineerModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SalesEngineerModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SalesEngineerModel value)  $default,){
final _that = this;
switch (_that) {
case _SalesEngineerModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SalesEngineerModel value)?  $default,){
final _that = this;
switch (_that) {
case _SalesEngineerModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int? id, @JsonKey(name: 'name')  String? name, @JsonKey(name: 'username')  String? username, @JsonKey(name: 'user_type')  String? userType, @JsonKey(name: 'phone')  String? phone, @JsonKey(name: 'email')  String? email, @JsonKey(name: 'rating')  double? rating, @JsonKey(name: 'rating_average')  double ratingAverage, @JsonKey(name: 'ratings_count')  int ratingsCount, @JsonKey(name: 'address')  String? address, @JsonKey(name: 'latitude')  String? latitude, @JsonKey(name: 'longitude')  String? longitude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SalesEngineerModel() when $default != null:
return $default(_that.id,_that.name,_that.username,_that.userType,_that.phone,_that.email,_that.rating,_that.ratingAverage,_that.ratingsCount,_that.address,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int? id, @JsonKey(name: 'name')  String? name, @JsonKey(name: 'username')  String? username, @JsonKey(name: 'user_type')  String? userType, @JsonKey(name: 'phone')  String? phone, @JsonKey(name: 'email')  String? email, @JsonKey(name: 'rating')  double? rating, @JsonKey(name: 'rating_average')  double ratingAverage, @JsonKey(name: 'ratings_count')  int ratingsCount, @JsonKey(name: 'address')  String? address, @JsonKey(name: 'latitude')  String? latitude, @JsonKey(name: 'longitude')  String? longitude)  $default,) {final _that = this;
switch (_that) {
case _SalesEngineerModel():
return $default(_that.id,_that.name,_that.username,_that.userType,_that.phone,_that.email,_that.rating,_that.ratingAverage,_that.ratingsCount,_that.address,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  int? id, @JsonKey(name: 'name')  String? name, @JsonKey(name: 'username')  String? username, @JsonKey(name: 'user_type')  String? userType, @JsonKey(name: 'phone')  String? phone, @JsonKey(name: 'email')  String? email, @JsonKey(name: 'rating')  double? rating, @JsonKey(name: 'rating_average')  double ratingAverage, @JsonKey(name: 'ratings_count')  int ratingsCount, @JsonKey(name: 'address')  String? address, @JsonKey(name: 'latitude')  String? latitude, @JsonKey(name: 'longitude')  String? longitude)?  $default,) {final _that = this;
switch (_that) {
case _SalesEngineerModel() when $default != null:
return $default(_that.id,_that.name,_that.username,_that.userType,_that.phone,_that.email,_that.rating,_that.ratingAverage,_that.ratingsCount,_that.address,_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SalesEngineerModel implements SalesEngineerModel {
  const _SalesEngineerModel({@JsonKey(name: 'id') this.id, @JsonKey(name: 'name') this.name, @JsonKey(name: 'username') this.username, @JsonKey(name: 'user_type') this.userType, @JsonKey(name: 'phone') this.phone, @JsonKey(name: 'email') this.email, @JsonKey(name: 'rating') this.rating, @JsonKey(name: 'rating_average') this.ratingAverage = 0.0, @JsonKey(name: 'ratings_count') this.ratingsCount = 0, @JsonKey(name: 'address') this.address, @JsonKey(name: 'latitude') this.latitude, @JsonKey(name: 'longitude') this.longitude});
  factory _SalesEngineerModel.fromJson(Map<String, dynamic> json) => _$SalesEngineerModelFromJson(json);

@override@JsonKey(name: 'id') final  int? id;
@override@JsonKey(name: 'name') final  String? name;
@override@JsonKey(name: 'username') final  String? username;
@override@JsonKey(name: 'user_type') final  String? userType;
@override@JsonKey(name: 'phone') final  String? phone;
@override@JsonKey(name: 'email') final  String? email;
@override@JsonKey(name: 'rating') final  double? rating;
@override@JsonKey(name: 'rating_average') final  double ratingAverage;
@override@JsonKey(name: 'ratings_count') final  int ratingsCount;
@override@JsonKey(name: 'address') final  String? address;
@override@JsonKey(name: 'latitude') final  String? latitude;
@override@JsonKey(name: 'longitude') final  String? longitude;

/// Create a copy of SalesEngineerModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SalesEngineerModelCopyWith<_SalesEngineerModel> get copyWith => __$SalesEngineerModelCopyWithImpl<_SalesEngineerModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SalesEngineerModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SalesEngineerModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.username, username) || other.username == username)&&(identical(other.userType, userType) || other.userType == userType)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.ratingAverage, ratingAverage) || other.ratingAverage == ratingAverage)&&(identical(other.ratingsCount, ratingsCount) || other.ratingsCount == ratingsCount)&&(identical(other.address, address) || other.address == address)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,username,userType,phone,email,rating,ratingAverage,ratingsCount,address,latitude,longitude);
}

@override
String toString() {
    return 'SalesEngineerModel(id: $id, name: $name, username: $username, userType: $userType, phone: $phone, email: $email, rating: $rating, ratingAverage: $ratingAverage, ratingsCount: $ratingsCount, address: $address, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$SalesEngineerModelCopyWith<$Res> implements $SalesEngineerModelCopyWith<$Res> {
  factory _$SalesEngineerModelCopyWith(_SalesEngineerModel value, $Res Function(_SalesEngineerModel) _then) = __$SalesEngineerModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') int? id,@JsonKey(name: 'name') String? name,@JsonKey(name: 'username') String? username,@JsonKey(name: 'user_type') String? userType,@JsonKey(name: 'phone') String? phone,@JsonKey(name: 'email') String? email,@JsonKey(name: 'rating') double? rating,@JsonKey(name: 'rating_average') double ratingAverage,@JsonKey(name: 'ratings_count') int ratingsCount,@JsonKey(name: 'address') String? address,@JsonKey(name: 'latitude') String? latitude,@JsonKey(name: 'longitude') String? longitude
});




}
/// @nodoc
class __$SalesEngineerModelCopyWithImpl<$Res>
    implements _$SalesEngineerModelCopyWith<$Res> {
  __$SalesEngineerModelCopyWithImpl(this._self, this._then);

  final _SalesEngineerModel _self;
  final $Res Function(_SalesEngineerModel) _then;

/// Create a copy of SalesEngineerModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? username = freezed,Object? userType = freezed,Object? phone = freezed,Object? email = freezed,Object? rating = freezed,Object? ratingAverage = null,Object? ratingsCount = null,Object? address = freezed,Object? latitude = freezed,Object? longitude = freezed,}) {
  return _then(_SalesEngineerModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,userType: freezed == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,ratingAverage: null == ratingAverage ? _self.ratingAverage : ratingAverage // ignore: cast_nullable_to_non_nullable
as double,ratingsCount: null == ratingsCount ? _self.ratingsCount : ratingsCount // ignore: cast_nullable_to_non_nullable
as int,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
