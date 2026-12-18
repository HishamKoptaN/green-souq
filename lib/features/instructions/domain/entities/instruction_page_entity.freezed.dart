// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'instruction_page_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InstructionPageEntity {

 String get imagePath; String get title; String? get englishImagePath; String? get description;
/// Create a copy of InstructionPageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InstructionPageEntityCopyWith<InstructionPageEntity> get copyWith => _$InstructionPageEntityCopyWithImpl<InstructionPageEntity>(this as InstructionPageEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InstructionPageEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InstructionPageEntity&&(identical(other.imagePath, _this.imagePath) || other.imagePath == _this.imagePath)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.englishImagePath, _this.englishImagePath) || other.englishImagePath == _this.englishImagePath)&&(identical(other.description, _this.description) || other.description == _this.description));
}


@override
int get hashCode {
  final _this = this as InstructionPageEntity;
  return Object.hash(runtimeType,_this.imagePath,_this.title,_this.englishImagePath,_this.description);
}

@override
String toString() {
  final _this = this as InstructionPageEntity;
  return 'InstructionPageEntity(imagePath: ${_this.imagePath}, title: ${_this.title}, englishImagePath: ${_this.englishImagePath}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $InstructionPageEntityCopyWith<$Res>  {
  factory $InstructionPageEntityCopyWith(InstructionPageEntity value, $Res Function(InstructionPageEntity) _then) = _$InstructionPageEntityCopyWithImpl;
@useResult
$Res call({
 String imagePath, String title, String? englishImagePath, String? description
});




}
/// @nodoc
class _$InstructionPageEntityCopyWithImpl<$Res>
    implements $InstructionPageEntityCopyWith<$Res> {
  _$InstructionPageEntityCopyWithImpl(this._self, this._then);

  final InstructionPageEntity _self;
  final $Res Function(InstructionPageEntity) _then;

/// Create a copy of InstructionPageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imagePath = null,Object? title = null,Object? englishImagePath = freezed,Object? description = freezed,}) {
  return _then(InstructionPageEntity(
imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,englishImagePath: freezed == englishImagePath ? _self.englishImagePath : englishImagePath // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InstructionPageEntity].
extension InstructionPageEntityPatterns on InstructionPageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InstructionPageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InstructionPageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InstructionPageEntity value)  $default,){
final _that = this;
switch (_that) {
case _InstructionPageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InstructionPageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _InstructionPageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String imagePath,  String title,  String? englishImagePath,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InstructionPageEntity() when $default != null:
return $default(_that.imagePath,_that.title,_that.englishImagePath,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String imagePath,  String title,  String? englishImagePath,  String? description)  $default,) {final _that = this;
switch (_that) {
case _InstructionPageEntity():
return $default(_that.imagePath,_that.title,_that.englishImagePath,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String imagePath,  String title,  String? englishImagePath,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _InstructionPageEntity() when $default != null:
return $default(_that.imagePath,_that.title,_that.englishImagePath,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _InstructionPageEntity extends InstructionPageEntity {
  const _InstructionPageEntity({required this.imagePath, required this.title, this.englishImagePath, this.description}): super._();
  

@override final  String imagePath;
@override final  String title;
@override final  String? englishImagePath;
@override final  String? description;

/// Create a copy of InstructionPageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InstructionPageEntityCopyWith<_InstructionPageEntity> get copyWith => __$InstructionPageEntityCopyWithImpl<_InstructionPageEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InstructionPageEntity&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.title, title) || other.title == title)&&(identical(other.englishImagePath, englishImagePath) || other.englishImagePath == englishImagePath)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode {
    return Object.hash(runtimeType,imagePath,title,englishImagePath,description);
}

@override
String toString() {
    return 'InstructionPageEntity(imagePath: $imagePath, title: $title, englishImagePath: $englishImagePath, description: $description)';
}


}

/// @nodoc
abstract mixin class _$InstructionPageEntityCopyWith<$Res> implements $InstructionPageEntityCopyWith<$Res> {
  factory _$InstructionPageEntityCopyWith(_InstructionPageEntity value, $Res Function(_InstructionPageEntity) _then) = __$InstructionPageEntityCopyWithImpl;
@override @useResult
$Res call({
 String imagePath, String title, String? englishImagePath, String? description
});




}
/// @nodoc
class __$InstructionPageEntityCopyWithImpl<$Res>
    implements _$InstructionPageEntityCopyWith<$Res> {
  __$InstructionPageEntityCopyWithImpl(this._self, this._then);

  final _InstructionPageEntity _self;
  final $Res Function(_InstructionPageEntity) _then;

/// Create a copy of InstructionPageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imagePath = null,Object? title = null,Object? englishImagePath = freezed,Object? description = freezed,}) {
  return _then(_InstructionPageEntity(
imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,englishImagePath: freezed == englishImagePath ? _self.englishImagePath : englishImagePath // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
