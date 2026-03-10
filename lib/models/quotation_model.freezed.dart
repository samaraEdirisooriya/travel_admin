// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotation_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuotationModel {

 String get id; String get clientId; String? get eventId; String get title; String get packageType;// Save, Standard, Premium, Incentive, Golf
 int get numberOfPax; DateTime get travelStartDate; DateTime get travelEndDate; double get baseExchangeRate; String get baseCurrency; String get localCurrency; double get totalNetCost; double get totalGrossPrice; double get profitMarginPercentage; String get status;// Draft, Review, Approved, Sent, Rejected
 String? get pdfUrl;// URL to generated proposal PDF
 String? get remarks; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of QuotationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuotationModelCopyWith<QuotationModel> get copyWith => _$QuotationModelCopyWithImpl<QuotationModel>(this as QuotationModel, _$identity);

  /// Serializes this QuotationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.title, title) || other.title == title)&&(identical(other.packageType, packageType) || other.packageType == packageType)&&(identical(other.numberOfPax, numberOfPax) || other.numberOfPax == numberOfPax)&&(identical(other.travelStartDate, travelStartDate) || other.travelStartDate == travelStartDate)&&(identical(other.travelEndDate, travelEndDate) || other.travelEndDate == travelEndDate)&&(identical(other.baseExchangeRate, baseExchangeRate) || other.baseExchangeRate == baseExchangeRate)&&(identical(other.baseCurrency, baseCurrency) || other.baseCurrency == baseCurrency)&&(identical(other.localCurrency, localCurrency) || other.localCurrency == localCurrency)&&(identical(other.totalNetCost, totalNetCost) || other.totalNetCost == totalNetCost)&&(identical(other.totalGrossPrice, totalGrossPrice) || other.totalGrossPrice == totalGrossPrice)&&(identical(other.profitMarginPercentage, profitMarginPercentage) || other.profitMarginPercentage == profitMarginPercentage)&&(identical(other.status, status) || other.status == status)&&(identical(other.pdfUrl, pdfUrl) || other.pdfUrl == pdfUrl)&&(identical(other.remarks, remarks) || other.remarks == remarks)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,clientId,eventId,title,packageType,numberOfPax,travelStartDate,travelEndDate,baseExchangeRate,baseCurrency,localCurrency,totalNetCost,totalGrossPrice,profitMarginPercentage,status,pdfUrl,remarks,createdAt,updatedAt]);

@override
String toString() {
  return 'QuotationModel(id: $id, clientId: $clientId, eventId: $eventId, title: $title, packageType: $packageType, numberOfPax: $numberOfPax, travelStartDate: $travelStartDate, travelEndDate: $travelEndDate, baseExchangeRate: $baseExchangeRate, baseCurrency: $baseCurrency, localCurrency: $localCurrency, totalNetCost: $totalNetCost, totalGrossPrice: $totalGrossPrice, profitMarginPercentage: $profitMarginPercentage, status: $status, pdfUrl: $pdfUrl, remarks: $remarks, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $QuotationModelCopyWith<$Res>  {
  factory $QuotationModelCopyWith(QuotationModel value, $Res Function(QuotationModel) _then) = _$QuotationModelCopyWithImpl;
@useResult
$Res call({
 String id, String clientId, String? eventId, String title, String packageType, int numberOfPax, DateTime travelStartDate, DateTime travelEndDate, double baseExchangeRate, String baseCurrency, String localCurrency, double totalNetCost, double totalGrossPrice, double profitMarginPercentage, String status, String? pdfUrl, String? remarks, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$QuotationModelCopyWithImpl<$Res>
    implements $QuotationModelCopyWith<$Res> {
  _$QuotationModelCopyWithImpl(this._self, this._then);

  final QuotationModel _self;
  final $Res Function(QuotationModel) _then;

/// Create a copy of QuotationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? clientId = null,Object? eventId = freezed,Object? title = null,Object? packageType = null,Object? numberOfPax = null,Object? travelStartDate = null,Object? travelEndDate = null,Object? baseExchangeRate = null,Object? baseCurrency = null,Object? localCurrency = null,Object? totalNetCost = null,Object? totalGrossPrice = null,Object? profitMarginPercentage = null,Object? status = null,Object? pdfUrl = freezed,Object? remarks = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,eventId: freezed == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,packageType: null == packageType ? _self.packageType : packageType // ignore: cast_nullable_to_non_nullable
as String,numberOfPax: null == numberOfPax ? _self.numberOfPax : numberOfPax // ignore: cast_nullable_to_non_nullable
as int,travelStartDate: null == travelStartDate ? _self.travelStartDate : travelStartDate // ignore: cast_nullable_to_non_nullable
as DateTime,travelEndDate: null == travelEndDate ? _self.travelEndDate : travelEndDate // ignore: cast_nullable_to_non_nullable
as DateTime,baseExchangeRate: null == baseExchangeRate ? _self.baseExchangeRate : baseExchangeRate // ignore: cast_nullable_to_non_nullable
as double,baseCurrency: null == baseCurrency ? _self.baseCurrency : baseCurrency // ignore: cast_nullable_to_non_nullable
as String,localCurrency: null == localCurrency ? _self.localCurrency : localCurrency // ignore: cast_nullable_to_non_nullable
as String,totalNetCost: null == totalNetCost ? _self.totalNetCost : totalNetCost // ignore: cast_nullable_to_non_nullable
as double,totalGrossPrice: null == totalGrossPrice ? _self.totalGrossPrice : totalGrossPrice // ignore: cast_nullable_to_non_nullable
as double,profitMarginPercentage: null == profitMarginPercentage ? _self.profitMarginPercentage : profitMarginPercentage // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,pdfUrl: freezed == pdfUrl ? _self.pdfUrl : pdfUrl // ignore: cast_nullable_to_non_nullable
as String?,remarks: freezed == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuotationModel].
extension QuotationModelPatterns on QuotationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuotationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuotationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuotationModel value)  $default,){
final _that = this;
switch (_that) {
case _QuotationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuotationModel value)?  $default,){
final _that = this;
switch (_that) {
case _QuotationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String clientId,  String? eventId,  String title,  String packageType,  int numberOfPax,  DateTime travelStartDate,  DateTime travelEndDate,  double baseExchangeRate,  String baseCurrency,  String localCurrency,  double totalNetCost,  double totalGrossPrice,  double profitMarginPercentage,  String status,  String? pdfUrl,  String? remarks,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuotationModel() when $default != null:
return $default(_that.id,_that.clientId,_that.eventId,_that.title,_that.packageType,_that.numberOfPax,_that.travelStartDate,_that.travelEndDate,_that.baseExchangeRate,_that.baseCurrency,_that.localCurrency,_that.totalNetCost,_that.totalGrossPrice,_that.profitMarginPercentage,_that.status,_that.pdfUrl,_that.remarks,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String clientId,  String? eventId,  String title,  String packageType,  int numberOfPax,  DateTime travelStartDate,  DateTime travelEndDate,  double baseExchangeRate,  String baseCurrency,  String localCurrency,  double totalNetCost,  double totalGrossPrice,  double profitMarginPercentage,  String status,  String? pdfUrl,  String? remarks,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _QuotationModel():
return $default(_that.id,_that.clientId,_that.eventId,_that.title,_that.packageType,_that.numberOfPax,_that.travelStartDate,_that.travelEndDate,_that.baseExchangeRate,_that.baseCurrency,_that.localCurrency,_that.totalNetCost,_that.totalGrossPrice,_that.profitMarginPercentage,_that.status,_that.pdfUrl,_that.remarks,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String clientId,  String? eventId,  String title,  String packageType,  int numberOfPax,  DateTime travelStartDate,  DateTime travelEndDate,  double baseExchangeRate,  String baseCurrency,  String localCurrency,  double totalNetCost,  double totalGrossPrice,  double profitMarginPercentage,  String status,  String? pdfUrl,  String? remarks,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _QuotationModel() when $default != null:
return $default(_that.id,_that.clientId,_that.eventId,_that.title,_that.packageType,_that.numberOfPax,_that.travelStartDate,_that.travelEndDate,_that.baseExchangeRate,_that.baseCurrency,_that.localCurrency,_that.totalNetCost,_that.totalGrossPrice,_that.profitMarginPercentage,_that.status,_that.pdfUrl,_that.remarks,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuotationModel implements QuotationModel {
  const _QuotationModel({required this.id, required this.clientId, this.eventId, required this.title, required this.packageType, required this.numberOfPax, required this.travelStartDate, required this.travelEndDate, required this.baseExchangeRate, this.baseCurrency = 'KRW', this.localCurrency = 'THB', required this.totalNetCost, required this.totalGrossPrice, required this.profitMarginPercentage, this.status = 'Draft', this.pdfUrl, this.remarks, this.createdAt, this.updatedAt});
  factory _QuotationModel.fromJson(Map<String, dynamic> json) => _$QuotationModelFromJson(json);

@override final  String id;
@override final  String clientId;
@override final  String? eventId;
@override final  String title;
@override final  String packageType;
// Save, Standard, Premium, Incentive, Golf
@override final  int numberOfPax;
@override final  DateTime travelStartDate;
@override final  DateTime travelEndDate;
@override final  double baseExchangeRate;
@override@JsonKey() final  String baseCurrency;
@override@JsonKey() final  String localCurrency;
@override final  double totalNetCost;
@override final  double totalGrossPrice;
@override final  double profitMarginPercentage;
@override@JsonKey() final  String status;
// Draft, Review, Approved, Sent, Rejected
@override final  String? pdfUrl;
// URL to generated proposal PDF
@override final  String? remarks;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of QuotationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuotationModelCopyWith<_QuotationModel> get copyWith => __$QuotationModelCopyWithImpl<_QuotationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuotationModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuotationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.title, title) || other.title == title)&&(identical(other.packageType, packageType) || other.packageType == packageType)&&(identical(other.numberOfPax, numberOfPax) || other.numberOfPax == numberOfPax)&&(identical(other.travelStartDate, travelStartDate) || other.travelStartDate == travelStartDate)&&(identical(other.travelEndDate, travelEndDate) || other.travelEndDate == travelEndDate)&&(identical(other.baseExchangeRate, baseExchangeRate) || other.baseExchangeRate == baseExchangeRate)&&(identical(other.baseCurrency, baseCurrency) || other.baseCurrency == baseCurrency)&&(identical(other.localCurrency, localCurrency) || other.localCurrency == localCurrency)&&(identical(other.totalNetCost, totalNetCost) || other.totalNetCost == totalNetCost)&&(identical(other.totalGrossPrice, totalGrossPrice) || other.totalGrossPrice == totalGrossPrice)&&(identical(other.profitMarginPercentage, profitMarginPercentage) || other.profitMarginPercentage == profitMarginPercentage)&&(identical(other.status, status) || other.status == status)&&(identical(other.pdfUrl, pdfUrl) || other.pdfUrl == pdfUrl)&&(identical(other.remarks, remarks) || other.remarks == remarks)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,clientId,eventId,title,packageType,numberOfPax,travelStartDate,travelEndDate,baseExchangeRate,baseCurrency,localCurrency,totalNetCost,totalGrossPrice,profitMarginPercentage,status,pdfUrl,remarks,createdAt,updatedAt]);

@override
String toString() {
  return 'QuotationModel(id: $id, clientId: $clientId, eventId: $eventId, title: $title, packageType: $packageType, numberOfPax: $numberOfPax, travelStartDate: $travelStartDate, travelEndDate: $travelEndDate, baseExchangeRate: $baseExchangeRate, baseCurrency: $baseCurrency, localCurrency: $localCurrency, totalNetCost: $totalNetCost, totalGrossPrice: $totalGrossPrice, profitMarginPercentage: $profitMarginPercentage, status: $status, pdfUrl: $pdfUrl, remarks: $remarks, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$QuotationModelCopyWith<$Res> implements $QuotationModelCopyWith<$Res> {
  factory _$QuotationModelCopyWith(_QuotationModel value, $Res Function(_QuotationModel) _then) = __$QuotationModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String clientId, String? eventId, String title, String packageType, int numberOfPax, DateTime travelStartDate, DateTime travelEndDate, double baseExchangeRate, String baseCurrency, String localCurrency, double totalNetCost, double totalGrossPrice, double profitMarginPercentage, String status, String? pdfUrl, String? remarks, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$QuotationModelCopyWithImpl<$Res>
    implements _$QuotationModelCopyWith<$Res> {
  __$QuotationModelCopyWithImpl(this._self, this._then);

  final _QuotationModel _self;
  final $Res Function(_QuotationModel) _then;

/// Create a copy of QuotationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? clientId = null,Object? eventId = freezed,Object? title = null,Object? packageType = null,Object? numberOfPax = null,Object? travelStartDate = null,Object? travelEndDate = null,Object? baseExchangeRate = null,Object? baseCurrency = null,Object? localCurrency = null,Object? totalNetCost = null,Object? totalGrossPrice = null,Object? profitMarginPercentage = null,Object? status = null,Object? pdfUrl = freezed,Object? remarks = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_QuotationModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,eventId: freezed == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,packageType: null == packageType ? _self.packageType : packageType // ignore: cast_nullable_to_non_nullable
as String,numberOfPax: null == numberOfPax ? _self.numberOfPax : numberOfPax // ignore: cast_nullable_to_non_nullable
as int,travelStartDate: null == travelStartDate ? _self.travelStartDate : travelStartDate // ignore: cast_nullable_to_non_nullable
as DateTime,travelEndDate: null == travelEndDate ? _self.travelEndDate : travelEndDate // ignore: cast_nullable_to_non_nullable
as DateTime,baseExchangeRate: null == baseExchangeRate ? _self.baseExchangeRate : baseExchangeRate // ignore: cast_nullable_to_non_nullable
as double,baseCurrency: null == baseCurrency ? _self.baseCurrency : baseCurrency // ignore: cast_nullable_to_non_nullable
as String,localCurrency: null == localCurrency ? _self.localCurrency : localCurrency // ignore: cast_nullable_to_non_nullable
as String,totalNetCost: null == totalNetCost ? _self.totalNetCost : totalNetCost // ignore: cast_nullable_to_non_nullable
as double,totalGrossPrice: null == totalGrossPrice ? _self.totalGrossPrice : totalGrossPrice // ignore: cast_nullable_to_non_nullable
as double,profitMarginPercentage: null == profitMarginPercentage ? _self.profitMarginPercentage : profitMarginPercentage // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,pdfUrl: freezed == pdfUrl ? _self.pdfUrl : pdfUrl // ignore: cast_nullable_to_non_nullable
as String?,remarks: freezed == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
