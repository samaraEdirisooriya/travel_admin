// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'guide_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GuideModel {

 String get id; String get name; String get email; String get phone; List<String> get languages; String get grade;// e.g., 'A', 'B', 'C'
 double? get dailyRate; bool get isActive; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of GuideModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuideModelCopyWith<GuideModel> get copyWith => _$GuideModelCopyWithImpl<GuideModel>(this as GuideModel, _$identity);

  /// Serializes this GuideModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuideModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&const DeepCollectionEquality().equals(other.languages, languages)&&(identical(other.grade, grade) || other.grade == grade)&&(identical(other.dailyRate, dailyRate) || other.dailyRate == dailyRate)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,email,phone,const DeepCollectionEquality().hash(languages),grade,dailyRate,isActive,createdAt,updatedAt);

@override
String toString() {
  return 'GuideModel(id: $id, name: $name, email: $email, phone: $phone, languages: $languages, grade: $grade, dailyRate: $dailyRate, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $GuideModelCopyWith<$Res>  {
  factory $GuideModelCopyWith(GuideModel value, $Res Function(GuideModel) _then) = _$GuideModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String email, String phone, List<String> languages, String grade, double? dailyRate, bool isActive, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$GuideModelCopyWithImpl<$Res>
    implements $GuideModelCopyWith<$Res> {
  _$GuideModelCopyWithImpl(this._self, this._then);

  final GuideModel _self;
  final $Res Function(GuideModel) _then;

/// Create a copy of GuideModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? phone = null,Object? languages = null,Object? grade = null,Object? dailyRate = freezed,Object? isActive = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,grade: null == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as String,dailyRate: freezed == dailyRate ? _self.dailyRate : dailyRate // ignore: cast_nullable_to_non_nullable
as double?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [GuideModel].
extension GuideModelPatterns on GuideModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GuideModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GuideModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GuideModel value)  $default,){
final _that = this;
switch (_that) {
case _GuideModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GuideModel value)?  $default,){
final _that = this;
switch (_that) {
case _GuideModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String email,  String phone,  List<String> languages,  String grade,  double? dailyRate,  bool isActive,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GuideModel() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.phone,_that.languages,_that.grade,_that.dailyRate,_that.isActive,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String email,  String phone,  List<String> languages,  String grade,  double? dailyRate,  bool isActive,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _GuideModel():
return $default(_that.id,_that.name,_that.email,_that.phone,_that.languages,_that.grade,_that.dailyRate,_that.isActive,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String email,  String phone,  List<String> languages,  String grade,  double? dailyRate,  bool isActive,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _GuideModel() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.phone,_that.languages,_that.grade,_that.dailyRate,_that.isActive,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GuideModel implements GuideModel {
  const _GuideModel({required this.id, required this.name, required this.email, required this.phone, required final  List<String> languages, required this.grade, this.dailyRate, this.isActive = true, this.createdAt, this.updatedAt}): _languages = languages;
  factory _GuideModel.fromJson(Map<String, dynamic> json) => _$GuideModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String email;
@override final  String phone;
 final  List<String> _languages;
@override List<String> get languages {
  if (_languages is EqualUnmodifiableListView) return _languages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_languages);
}

@override final  String grade;
// e.g., 'A', 'B', 'C'
@override final  double? dailyRate;
@override@JsonKey() final  bool isActive;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of GuideModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuideModelCopyWith<_GuideModel> get copyWith => __$GuideModelCopyWithImpl<_GuideModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GuideModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GuideModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&const DeepCollectionEquality().equals(other._languages, _languages)&&(identical(other.grade, grade) || other.grade == grade)&&(identical(other.dailyRate, dailyRate) || other.dailyRate == dailyRate)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,email,phone,const DeepCollectionEquality().hash(_languages),grade,dailyRate,isActive,createdAt,updatedAt);

@override
String toString() {
  return 'GuideModel(id: $id, name: $name, email: $email, phone: $phone, languages: $languages, grade: $grade, dailyRate: $dailyRate, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$GuideModelCopyWith<$Res> implements $GuideModelCopyWith<$Res> {
  factory _$GuideModelCopyWith(_GuideModel value, $Res Function(_GuideModel) _then) = __$GuideModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String email, String phone, List<String> languages, String grade, double? dailyRate, bool isActive, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$GuideModelCopyWithImpl<$Res>
    implements _$GuideModelCopyWith<$Res> {
  __$GuideModelCopyWithImpl(this._self, this._then);

  final _GuideModel _self;
  final $Res Function(_GuideModel) _then;

/// Create a copy of GuideModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? phone = null,Object? languages = null,Object? grade = null,Object? dailyRate = freezed,Object? isActive = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_GuideModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,languages: null == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,grade: null == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as String,dailyRate: freezed == dailyRate ? _self.dailyRate : dailyRate // ignore: cast_nullable_to_non_nullable
as double?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
