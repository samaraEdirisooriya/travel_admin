// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cost_component_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CostComponentModel {

 String get id; String get quotationId; String get category;// Hotel, Meal, Vehicle, Guide, Attraction, Other
 String get description; double get netCost; String get currency; int get quantity; int get days;// For daily rates
 double? get marginPercentage; double get totalGross;// Calculated field ideally
 String? get remark;
/// Create a copy of CostComponentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CostComponentModelCopyWith<CostComponentModel> get copyWith => _$CostComponentModelCopyWithImpl<CostComponentModel>(this as CostComponentModel, _$identity);

  /// Serializes this CostComponentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CostComponentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.quotationId, quotationId) || other.quotationId == quotationId)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.netCost, netCost) || other.netCost == netCost)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.days, days) || other.days == days)&&(identical(other.marginPercentage, marginPercentage) || other.marginPercentage == marginPercentage)&&(identical(other.totalGross, totalGross) || other.totalGross == totalGross)&&(identical(other.remark, remark) || other.remark == remark));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,quotationId,category,description,netCost,currency,quantity,days,marginPercentage,totalGross,remark);

@override
String toString() {
  return 'CostComponentModel(id: $id, quotationId: $quotationId, category: $category, description: $description, netCost: $netCost, currency: $currency, quantity: $quantity, days: $days, marginPercentage: $marginPercentage, totalGross: $totalGross, remark: $remark)';
}


}

/// @nodoc
abstract mixin class $CostComponentModelCopyWith<$Res>  {
  factory $CostComponentModelCopyWith(CostComponentModel value, $Res Function(CostComponentModel) _then) = _$CostComponentModelCopyWithImpl;
@useResult
$Res call({
 String id, String quotationId, String category, String description, double netCost, String currency, int quantity, int days, double? marginPercentage, double totalGross, String? remark
});




}
/// @nodoc
class _$CostComponentModelCopyWithImpl<$Res>
    implements $CostComponentModelCopyWith<$Res> {
  _$CostComponentModelCopyWithImpl(this._self, this._then);

  final CostComponentModel _self;
  final $Res Function(CostComponentModel) _then;

/// Create a copy of CostComponentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? quotationId = null,Object? category = null,Object? description = null,Object? netCost = null,Object? currency = null,Object? quantity = null,Object? days = null,Object? marginPercentage = freezed,Object? totalGross = null,Object? remark = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,quotationId: null == quotationId ? _self.quotationId : quotationId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,netCost: null == netCost ? _self.netCost : netCost // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,marginPercentage: freezed == marginPercentage ? _self.marginPercentage : marginPercentage // ignore: cast_nullable_to_non_nullable
as double?,totalGross: null == totalGross ? _self.totalGross : totalGross // ignore: cast_nullable_to_non_nullable
as double,remark: freezed == remark ? _self.remark : remark // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CostComponentModel].
extension CostComponentModelPatterns on CostComponentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CostComponentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CostComponentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CostComponentModel value)  $default,){
final _that = this;
switch (_that) {
case _CostComponentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CostComponentModel value)?  $default,){
final _that = this;
switch (_that) {
case _CostComponentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String quotationId,  String category,  String description,  double netCost,  String currency,  int quantity,  int days,  double? marginPercentage,  double totalGross,  String? remark)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CostComponentModel() when $default != null:
return $default(_that.id,_that.quotationId,_that.category,_that.description,_that.netCost,_that.currency,_that.quantity,_that.days,_that.marginPercentage,_that.totalGross,_that.remark);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String quotationId,  String category,  String description,  double netCost,  String currency,  int quantity,  int days,  double? marginPercentage,  double totalGross,  String? remark)  $default,) {final _that = this;
switch (_that) {
case _CostComponentModel():
return $default(_that.id,_that.quotationId,_that.category,_that.description,_that.netCost,_that.currency,_that.quantity,_that.days,_that.marginPercentage,_that.totalGross,_that.remark);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String quotationId,  String category,  String description,  double netCost,  String currency,  int quantity,  int days,  double? marginPercentage,  double totalGross,  String? remark)?  $default,) {final _that = this;
switch (_that) {
case _CostComponentModel() when $default != null:
return $default(_that.id,_that.quotationId,_that.category,_that.description,_that.netCost,_that.currency,_that.quantity,_that.days,_that.marginPercentage,_that.totalGross,_that.remark);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CostComponentModel implements CostComponentModel {
  const _CostComponentModel({required this.id, required this.quotationId, required this.category, required this.description, required this.netCost, required this.currency, this.quantity = 1, required this.days, this.marginPercentage, required this.totalGross, this.remark});
  factory _CostComponentModel.fromJson(Map<String, dynamic> json) => _$CostComponentModelFromJson(json);

@override final  String id;
@override final  String quotationId;
@override final  String category;
// Hotel, Meal, Vehicle, Guide, Attraction, Other
@override final  String description;
@override final  double netCost;
@override final  String currency;
@override@JsonKey() final  int quantity;
@override final  int days;
// For daily rates
@override final  double? marginPercentage;
@override final  double totalGross;
// Calculated field ideally
@override final  String? remark;

/// Create a copy of CostComponentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CostComponentModelCopyWith<_CostComponentModel> get copyWith => __$CostComponentModelCopyWithImpl<_CostComponentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CostComponentModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CostComponentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.quotationId, quotationId) || other.quotationId == quotationId)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.netCost, netCost) || other.netCost == netCost)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.days, days) || other.days == days)&&(identical(other.marginPercentage, marginPercentage) || other.marginPercentage == marginPercentage)&&(identical(other.totalGross, totalGross) || other.totalGross == totalGross)&&(identical(other.remark, remark) || other.remark == remark));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,quotationId,category,description,netCost,currency,quantity,days,marginPercentage,totalGross,remark);

@override
String toString() {
  return 'CostComponentModel(id: $id, quotationId: $quotationId, category: $category, description: $description, netCost: $netCost, currency: $currency, quantity: $quantity, days: $days, marginPercentage: $marginPercentage, totalGross: $totalGross, remark: $remark)';
}


}

/// @nodoc
abstract mixin class _$CostComponentModelCopyWith<$Res> implements $CostComponentModelCopyWith<$Res> {
  factory _$CostComponentModelCopyWith(_CostComponentModel value, $Res Function(_CostComponentModel) _then) = __$CostComponentModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String quotationId, String category, String description, double netCost, String currency, int quantity, int days, double? marginPercentage, double totalGross, String? remark
});




}
/// @nodoc
class __$CostComponentModelCopyWithImpl<$Res>
    implements _$CostComponentModelCopyWith<$Res> {
  __$CostComponentModelCopyWithImpl(this._self, this._then);

  final _CostComponentModel _self;
  final $Res Function(_CostComponentModel) _then;

/// Create a copy of CostComponentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? quotationId = null,Object? category = null,Object? description = null,Object? netCost = null,Object? currency = null,Object? quantity = null,Object? days = null,Object? marginPercentage = freezed,Object? totalGross = null,Object? remark = freezed,}) {
  return _then(_CostComponentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,quotationId: null == quotationId ? _self.quotationId : quotationId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,netCost: null == netCost ? _self.netCost : netCost // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,marginPercentage: freezed == marginPercentage ? _self.marginPercentage : marginPercentage // ignore: cast_nullable_to_non_nullable
as double?,totalGross: null == totalGross ? _self.totalGross : totalGross // ignore: cast_nullable_to_non_nullable
as double,remark: freezed == remark ? _self.remark : remark // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
