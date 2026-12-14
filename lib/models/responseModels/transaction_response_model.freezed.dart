// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

FetchWithdrawalDetailsResponseModel
    _$FetchWithdrawalDetailsResponseModelFromJson(Map<String, dynamic> json) {
  return _FetchWithdrawalDetailsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$FetchWithdrawalDetailsResponseModel {
  int? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  WithdrawalDetailsModel? get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FetchWithdrawalDetailsResponseModelCopyWith<
          FetchWithdrawalDetailsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FetchWithdrawalDetailsResponseModelCopyWith<$Res> {
  factory $FetchWithdrawalDetailsResponseModelCopyWith(
          FetchWithdrawalDetailsResponseModel value,
          $Res Function(FetchWithdrawalDetailsResponseModel) then) =
      _$FetchWithdrawalDetailsResponseModelCopyWithImpl<$Res,
          FetchWithdrawalDetailsResponseModel>;
  @useResult
  $Res call({int? status, String? message, WithdrawalDetailsModel? data});

  $WithdrawalDetailsModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$FetchWithdrawalDetailsResponseModelCopyWithImpl<$Res,
        $Val extends FetchWithdrawalDetailsResponseModel>
    implements $FetchWithdrawalDetailsResponseModelCopyWith<$Res> {
  _$FetchWithdrawalDetailsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as WithdrawalDetailsModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $WithdrawalDetailsModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $WithdrawalDetailsModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FetchWithdrawalDetailsResponseModelImplCopyWith<$Res>
    implements $FetchWithdrawalDetailsResponseModelCopyWith<$Res> {
  factory _$$FetchWithdrawalDetailsResponseModelImplCopyWith(
          _$FetchWithdrawalDetailsResponseModelImpl value,
          $Res Function(_$FetchWithdrawalDetailsResponseModelImpl) then) =
      __$$FetchWithdrawalDetailsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? status, String? message, WithdrawalDetailsModel? data});

  @override
  $WithdrawalDetailsModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$FetchWithdrawalDetailsResponseModelImplCopyWithImpl<$Res>
    extends _$FetchWithdrawalDetailsResponseModelCopyWithImpl<$Res,
        _$FetchWithdrawalDetailsResponseModelImpl>
    implements _$$FetchWithdrawalDetailsResponseModelImplCopyWith<$Res> {
  __$$FetchWithdrawalDetailsResponseModelImplCopyWithImpl(
      _$FetchWithdrawalDetailsResponseModelImpl _value,
      $Res Function(_$FetchWithdrawalDetailsResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_$FetchWithdrawalDetailsResponseModelImpl(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as WithdrawalDetailsModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FetchWithdrawalDetailsResponseModelImpl
    implements _FetchWithdrawalDetailsResponseModel {
  const _$FetchWithdrawalDetailsResponseModelImpl(
      {this.status, this.message, this.data});

  factory _$FetchWithdrawalDetailsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$FetchWithdrawalDetailsResponseModelImplFromJson(json);

  @override
  final int? status;
  @override
  final String? message;
  @override
  final WithdrawalDetailsModel? data;

  @override
  String toString() {
    return 'FetchWithdrawalDetailsResponseModel(status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchWithdrawalDetailsResponseModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchWithdrawalDetailsResponseModelImplCopyWith<
          _$FetchWithdrawalDetailsResponseModelImpl>
      get copyWith => __$$FetchWithdrawalDetailsResponseModelImplCopyWithImpl<
          _$FetchWithdrawalDetailsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FetchWithdrawalDetailsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _FetchWithdrawalDetailsResponseModel
    implements FetchWithdrawalDetailsResponseModel {
  const factory _FetchWithdrawalDetailsResponseModel(
          {final int? status,
          final String? message,
          final WithdrawalDetailsModel? data}) =
      _$FetchWithdrawalDetailsResponseModelImpl;

  factory _FetchWithdrawalDetailsResponseModel.fromJson(
          Map<String, dynamic> json) =
      _$FetchWithdrawalDetailsResponseModelImpl.fromJson;

  @override
  int? get status;
  @override
  String? get message;
  @override
  WithdrawalDetailsModel? get data;
  @override
  @JsonKey(ignore: true)
  _$$FetchWithdrawalDetailsResponseModelImplCopyWith<
          _$FetchWithdrawalDetailsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

WithdrawalDetailsModel _$WithdrawalDetailsModelFromJson(
    Map<String, dynamic> json) {
  return _WithdrawalDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$WithdrawalDetailsModel {
  double? get amount => throw _privateConstructorUsedError;
  bool? get isDocumentApproved => throw _privateConstructorUsedError;
  bool? get payUAuthetication => throw _privateConstructorUsedError;
  List<ChargesListModel>? get chargesList => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WithdrawalDetailsModelCopyWith<WithdrawalDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WithdrawalDetailsModelCopyWith<$Res> {
  factory $WithdrawalDetailsModelCopyWith(WithdrawalDetailsModel value,
          $Res Function(WithdrawalDetailsModel) then) =
      _$WithdrawalDetailsModelCopyWithImpl<$Res, WithdrawalDetailsModel>;
  @useResult
  $Res call(
      {double? amount,
      bool? isDocumentApproved,
      bool? payUAuthetication,
      List<ChargesListModel>? chargesList});
}

/// @nodoc
class _$WithdrawalDetailsModelCopyWithImpl<$Res,
        $Val extends WithdrawalDetailsModel>
    implements $WithdrawalDetailsModelCopyWith<$Res> {
  _$WithdrawalDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? isDocumentApproved = freezed,
    Object? payUAuthetication = freezed,
    Object? chargesList = freezed,
  }) {
    return _then(_value.copyWith(
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double?,
      isDocumentApproved: freezed == isDocumentApproved
          ? _value.isDocumentApproved
          : isDocumentApproved // ignore: cast_nullable_to_non_nullable
              as bool?,
      payUAuthetication: freezed == payUAuthetication
          ? _value.payUAuthetication
          : payUAuthetication // ignore: cast_nullable_to_non_nullable
              as bool?,
      chargesList: freezed == chargesList
          ? _value.chargesList
          : chargesList // ignore: cast_nullable_to_non_nullable
              as List<ChargesListModel>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WithdrawalDetailsModelImplCopyWith<$Res>
    implements $WithdrawalDetailsModelCopyWith<$Res> {
  factory _$$WithdrawalDetailsModelImplCopyWith(
          _$WithdrawalDetailsModelImpl value,
          $Res Function(_$WithdrawalDetailsModelImpl) then) =
      __$$WithdrawalDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double? amount,
      bool? isDocumentApproved,
      bool? payUAuthetication,
      List<ChargesListModel>? chargesList});
}

/// @nodoc
class __$$WithdrawalDetailsModelImplCopyWithImpl<$Res>
    extends _$WithdrawalDetailsModelCopyWithImpl<$Res,
        _$WithdrawalDetailsModelImpl>
    implements _$$WithdrawalDetailsModelImplCopyWith<$Res> {
  __$$WithdrawalDetailsModelImplCopyWithImpl(
      _$WithdrawalDetailsModelImpl _value,
      $Res Function(_$WithdrawalDetailsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? isDocumentApproved = freezed,
    Object? payUAuthetication = freezed,
    Object? chargesList = freezed,
  }) {
    return _then(_$WithdrawalDetailsModelImpl(
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double?,
      isDocumentApproved: freezed == isDocumentApproved
          ? _value.isDocumentApproved
          : isDocumentApproved // ignore: cast_nullable_to_non_nullable
              as bool?,
      payUAuthetication: freezed == payUAuthetication
          ? _value.payUAuthetication
          : payUAuthetication // ignore: cast_nullable_to_non_nullable
              as bool?,
      chargesList: freezed == chargesList
          ? _value._chargesList
          : chargesList // ignore: cast_nullable_to_non_nullable
              as List<ChargesListModel>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WithdrawalDetailsModelImpl implements _WithdrawalDetailsModel {
  const _$WithdrawalDetailsModelImpl(
      {this.amount,
      this.isDocumentApproved,
      this.payUAuthetication,
      final List<ChargesListModel>? chargesList})
      : _chargesList = chargesList;

  factory _$WithdrawalDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WithdrawalDetailsModelImplFromJson(json);

  @override
  final double? amount;
  @override
  final bool? isDocumentApproved;
  @override
  final bool? payUAuthetication;
  final List<ChargesListModel>? _chargesList;
  @override
  List<ChargesListModel>? get chargesList {
    final value = _chargesList;
    if (value == null) return null;
    if (_chargesList is EqualUnmodifiableListView) return _chargesList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'WithdrawalDetailsModel(amount: $amount, isDocumentApproved: $isDocumentApproved, payUAuthetication: $payUAuthetication, chargesList: $chargesList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WithdrawalDetailsModelImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.isDocumentApproved, isDocumentApproved) ||
                other.isDocumentApproved == isDocumentApproved) &&
            (identical(other.payUAuthetication, payUAuthetication) ||
                other.payUAuthetication == payUAuthetication) &&
            const DeepCollectionEquality()
                .equals(other._chargesList, _chargesList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, amount, isDocumentApproved,
      payUAuthetication, const DeepCollectionEquality().hash(_chargesList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WithdrawalDetailsModelImplCopyWith<_$WithdrawalDetailsModelImpl>
      get copyWith => __$$WithdrawalDetailsModelImplCopyWithImpl<
          _$WithdrawalDetailsModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WithdrawalDetailsModelImplToJson(
      this,
    );
  }
}

abstract class _WithdrawalDetailsModel implements WithdrawalDetailsModel {
  const factory _WithdrawalDetailsModel(
          {final double? amount,
          final bool? isDocumentApproved,
          final bool? payUAuthetication,
          final List<ChargesListModel>? chargesList}) =
      _$WithdrawalDetailsModelImpl;

  factory _WithdrawalDetailsModel.fromJson(Map<String, dynamic> json) =
      _$WithdrawalDetailsModelImpl.fromJson;

  @override
  double? get amount;
  @override
  bool? get isDocumentApproved;
  @override
  bool? get payUAuthetication;
  @override
  List<ChargesListModel>? get chargesList;
  @override
  @JsonKey(ignore: true)
  _$$WithdrawalDetailsModelImplCopyWith<_$WithdrawalDetailsModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ChargesListModel _$ChargesListModelFromJson(Map<String, dynamic> json) {
  return _ChargesListModel.fromJson(json);
}

/// @nodoc
mixin _$ChargesListModel {
  String? get name => throw _privateConstructorUsedError;
  double? get amount => throw _privateConstructorUsedError;
  String? get extraData => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChargesListModelCopyWith<ChargesListModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChargesListModelCopyWith<$Res> {
  factory $ChargesListModelCopyWith(
          ChargesListModel value, $Res Function(ChargesListModel) then) =
      _$ChargesListModelCopyWithImpl<$Res, ChargesListModel>;
  @useResult
  $Res call({String? name, double? amount, String? extraData});
}

/// @nodoc
class _$ChargesListModelCopyWithImpl<$Res, $Val extends ChargesListModel>
    implements $ChargesListModelCopyWith<$Res> {
  _$ChargesListModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? amount = freezed,
    Object? extraData = freezed,
  }) {
    return _then(_value.copyWith(
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double?,
      extraData: freezed == extraData
          ? _value.extraData
          : extraData // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChargesListModelImplCopyWith<$Res>
    implements $ChargesListModelCopyWith<$Res> {
  factory _$$ChargesListModelImplCopyWith(_$ChargesListModelImpl value,
          $Res Function(_$ChargesListModelImpl) then) =
      __$$ChargesListModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? name, double? amount, String? extraData});
}

/// @nodoc
class __$$ChargesListModelImplCopyWithImpl<$Res>
    extends _$ChargesListModelCopyWithImpl<$Res, _$ChargesListModelImpl>
    implements _$$ChargesListModelImplCopyWith<$Res> {
  __$$ChargesListModelImplCopyWithImpl(_$ChargesListModelImpl _value,
      $Res Function(_$ChargesListModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? amount = freezed,
    Object? extraData = freezed,
  }) {
    return _then(_$ChargesListModelImpl(
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double?,
      extraData: freezed == extraData
          ? _value.extraData
          : extraData // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChargesListModelImpl implements _ChargesListModel {
  const _$ChargesListModelImpl({this.name, this.amount, this.extraData});

  factory _$ChargesListModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChargesListModelImplFromJson(json);

  @override
  final String? name;
  @override
  final double? amount;
  @override
  final String? extraData;

  @override
  String toString() {
    return 'ChargesListModel(name: $name, amount: $amount, extraData: $extraData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChargesListModelImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.extraData, extraData) ||
                other.extraData == extraData));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name, amount, extraData);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChargesListModelImplCopyWith<_$ChargesListModelImpl> get copyWith =>
      __$$ChargesListModelImplCopyWithImpl<_$ChargesListModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChargesListModelImplToJson(
      this,
    );
  }
}

abstract class _ChargesListModel implements ChargesListModel {
  const factory _ChargesListModel(
      {final String? name,
      final double? amount,
      final String? extraData}) = _$ChargesListModelImpl;

  factory _ChargesListModel.fromJson(Map<String, dynamic> json) =
      _$ChargesListModelImpl.fromJson;

  @override
  String? get name;
  @override
  double? get amount;
  @override
  String? get extraData;
  @override
  @JsonKey(ignore: true)
  _$$ChargesListModelImplCopyWith<_$ChargesListModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AddBalanceResponseModel _$AddBalanceResponseModelFromJson(
    Map<String, dynamic> json) {
  return _AddBalanceResponseModel.fromJson(json);
}

/// @nodoc
mixin _$AddBalanceResponseModel {
  int? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  AddBalanceDataModel? get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AddBalanceResponseModelCopyWith<AddBalanceResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddBalanceResponseModelCopyWith<$Res> {
  factory $AddBalanceResponseModelCopyWith(AddBalanceResponseModel value,
          $Res Function(AddBalanceResponseModel) then) =
      _$AddBalanceResponseModelCopyWithImpl<$Res, AddBalanceResponseModel>;
  @useResult
  $Res call({int? status, String? message, AddBalanceDataModel? data});

  $AddBalanceDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$AddBalanceResponseModelCopyWithImpl<$Res,
        $Val extends AddBalanceResponseModel>
    implements $AddBalanceResponseModelCopyWith<$Res> {
  _$AddBalanceResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as AddBalanceDataModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $AddBalanceDataModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $AddBalanceDataModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AddBalanceResponseModelImplCopyWith<$Res>
    implements $AddBalanceResponseModelCopyWith<$Res> {
  factory _$$AddBalanceResponseModelImplCopyWith(
          _$AddBalanceResponseModelImpl value,
          $Res Function(_$AddBalanceResponseModelImpl) then) =
      __$$AddBalanceResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? status, String? message, AddBalanceDataModel? data});

  @override
  $AddBalanceDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$AddBalanceResponseModelImplCopyWithImpl<$Res>
    extends _$AddBalanceResponseModelCopyWithImpl<$Res,
        _$AddBalanceResponseModelImpl>
    implements _$$AddBalanceResponseModelImplCopyWith<$Res> {
  __$$AddBalanceResponseModelImplCopyWithImpl(
      _$AddBalanceResponseModelImpl _value,
      $Res Function(_$AddBalanceResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_$AddBalanceResponseModelImpl(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as AddBalanceDataModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AddBalanceResponseModelImpl implements _AddBalanceResponseModel {
  const _$AddBalanceResponseModelImpl({this.status, this.message, this.data});

  factory _$AddBalanceResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddBalanceResponseModelImplFromJson(json);

  @override
  final int? status;
  @override
  final String? message;
  @override
  final AddBalanceDataModel? data;

  @override
  String toString() {
    return 'AddBalanceResponseModel(status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddBalanceResponseModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddBalanceResponseModelImplCopyWith<_$AddBalanceResponseModelImpl>
      get copyWith => __$$AddBalanceResponseModelImplCopyWithImpl<
          _$AddBalanceResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AddBalanceResponseModelImplToJson(
      this,
    );
  }
}

abstract class _AddBalanceResponseModel implements AddBalanceResponseModel {
  const factory _AddBalanceResponseModel(
      {final int? status,
      final String? message,
      final AddBalanceDataModel? data}) = _$AddBalanceResponseModelImpl;

  factory _AddBalanceResponseModel.fromJson(Map<String, dynamic> json) =
      _$AddBalanceResponseModelImpl.fromJson;

  @override
  int? get status;
  @override
  String? get message;
  @override
  AddBalanceDataModel? get data;
  @override
  @JsonKey(ignore: true)
  _$$AddBalanceResponseModelImplCopyWith<_$AddBalanceResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AccountDetailsModel _$AccountDetailsModelFromJson(Map<String, dynamic> json) {
  return _AccountDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$AccountDetailsModel {
  int? get accountNumber => throw _privateConstructorUsedError;
  String? get bankName => throw _privateConstructorUsedError;
  String? get ifscCode => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AccountDetailsModelCopyWith<AccountDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AccountDetailsModelCopyWith<$Res> {
  factory $AccountDetailsModelCopyWith(
          AccountDetailsModel value, $Res Function(AccountDetailsModel) then) =
      _$AccountDetailsModelCopyWithImpl<$Res, AccountDetailsModel>;
  @useResult
  $Res call(
      {int? accountNumber, String? bankName, String? ifscCode, String? name});
}

/// @nodoc
class _$AccountDetailsModelCopyWithImpl<$Res, $Val extends AccountDetailsModel>
    implements $AccountDetailsModelCopyWith<$Res> {
  _$AccountDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountNumber = freezed,
    Object? bankName = freezed,
    Object? ifscCode = freezed,
    Object? name = freezed,
  }) {
    return _then(_value.copyWith(
      accountNumber: freezed == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      bankName: freezed == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String?,
      ifscCode: freezed == ifscCode
          ? _value.ifscCode
          : ifscCode // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AccountDetailsModelImplCopyWith<$Res>
    implements $AccountDetailsModelCopyWith<$Res> {
  factory _$$AccountDetailsModelImplCopyWith(_$AccountDetailsModelImpl value,
          $Res Function(_$AccountDetailsModelImpl) then) =
      __$$AccountDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? accountNumber, String? bankName, String? ifscCode, String? name});
}

/// @nodoc
class __$$AccountDetailsModelImplCopyWithImpl<$Res>
    extends _$AccountDetailsModelCopyWithImpl<$Res, _$AccountDetailsModelImpl>
    implements _$$AccountDetailsModelImplCopyWith<$Res> {
  __$$AccountDetailsModelImplCopyWithImpl(_$AccountDetailsModelImpl _value,
      $Res Function(_$AccountDetailsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountNumber = freezed,
    Object? bankName = freezed,
    Object? ifscCode = freezed,
    Object? name = freezed,
  }) {
    return _then(_$AccountDetailsModelImpl(
      accountNumber: freezed == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      bankName: freezed == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String?,
      ifscCode: freezed == ifscCode
          ? _value.ifscCode
          : ifscCode // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AccountDetailsModelImpl implements _AccountDetailsModel {
  const _$AccountDetailsModelImpl(
      {this.accountNumber, this.bankName, this.ifscCode, this.name});

  factory _$AccountDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AccountDetailsModelImplFromJson(json);

  @override
  final int? accountNumber;
  @override
  final String? bankName;
  @override
  final String? ifscCode;
  @override
  final String? name;

  @override
  String toString() {
    return 'AccountDetailsModel(accountNumber: $accountNumber, bankName: $bankName, ifscCode: $ifscCode, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AccountDetailsModelImpl &&
            (identical(other.accountNumber, accountNumber) ||
                other.accountNumber == accountNumber) &&
            (identical(other.bankName, bankName) ||
                other.bankName == bankName) &&
            (identical(other.ifscCode, ifscCode) ||
                other.ifscCode == ifscCode) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, accountNumber, bankName, ifscCode, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AccountDetailsModelImplCopyWith<_$AccountDetailsModelImpl> get copyWith =>
      __$$AccountDetailsModelImplCopyWithImpl<_$AccountDetailsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AccountDetailsModelImplToJson(
      this,
    );
  }
}

abstract class _AccountDetailsModel implements AccountDetailsModel {
  const factory _AccountDetailsModel(
      {final int? accountNumber,
      final String? bankName,
      final String? ifscCode,
      final String? name}) = _$AccountDetailsModelImpl;

  factory _AccountDetailsModel.fromJson(Map<String, dynamic> json) =
      _$AccountDetailsModelImpl.fromJson;

  @override
  int? get accountNumber;
  @override
  String? get bankName;
  @override
  String? get ifscCode;
  @override
  String? get name;
  @override
  @JsonKey(ignore: true)
  _$$AccountDetailsModelImplCopyWith<_$AccountDetailsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AddBalanceRequestModel _$AddBalanceRequestModelFromJson(
    Map<String, dynamic> json) {
  return _AddBalanceRequestModel.fromJson(json);
}

/// @nodoc
mixin _$AddBalanceRequestModel {
  double get amount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AddBalanceRequestModelCopyWith<AddBalanceRequestModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddBalanceRequestModelCopyWith<$Res> {
  factory $AddBalanceRequestModelCopyWith(AddBalanceRequestModel value,
          $Res Function(AddBalanceRequestModel) then) =
      _$AddBalanceRequestModelCopyWithImpl<$Res, AddBalanceRequestModel>;
  @useResult
  $Res call({double amount});
}

/// @nodoc
class _$AddBalanceRequestModelCopyWithImpl<$Res,
        $Val extends AddBalanceRequestModel>
    implements $AddBalanceRequestModelCopyWith<$Res> {
  _$AddBalanceRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
  }) {
    return _then(_value.copyWith(
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AddBalanceRequestModelImplCopyWith<$Res>
    implements $AddBalanceRequestModelCopyWith<$Res> {
  factory _$$AddBalanceRequestModelImplCopyWith(
          _$AddBalanceRequestModelImpl value,
          $Res Function(_$AddBalanceRequestModelImpl) then) =
      __$$AddBalanceRequestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double amount});
}

/// @nodoc
class __$$AddBalanceRequestModelImplCopyWithImpl<$Res>
    extends _$AddBalanceRequestModelCopyWithImpl<$Res,
        _$AddBalanceRequestModelImpl>
    implements _$$AddBalanceRequestModelImplCopyWith<$Res> {
  __$$AddBalanceRequestModelImplCopyWithImpl(
      _$AddBalanceRequestModelImpl _value,
      $Res Function(_$AddBalanceRequestModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
  }) {
    return _then(_$AddBalanceRequestModelImpl(
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AddBalanceRequestModelImpl implements _AddBalanceRequestModel {
  const _$AddBalanceRequestModelImpl({required this.amount});

  factory _$AddBalanceRequestModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddBalanceRequestModelImplFromJson(json);

  @override
  final double amount;

  @override
  String toString() {
    return 'AddBalanceRequestModel(amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddBalanceRequestModelImpl &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, amount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddBalanceRequestModelImplCopyWith<_$AddBalanceRequestModelImpl>
      get copyWith => __$$AddBalanceRequestModelImplCopyWithImpl<
          _$AddBalanceRequestModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AddBalanceRequestModelImplToJson(
      this,
    );
  }
}

abstract class _AddBalanceRequestModel implements AddBalanceRequestModel {
  const factory _AddBalanceRequestModel({required final double amount}) =
      _$AddBalanceRequestModelImpl;

  factory _AddBalanceRequestModel.fromJson(Map<String, dynamic> json) =
      _$AddBalanceRequestModelImpl.fromJson;

  @override
  double get amount;
  @override
  @JsonKey(ignore: true)
  _$$AddBalanceRequestModelImplCopyWith<_$AddBalanceRequestModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AddBalanceDataModel _$AddBalanceDataModelFromJson(Map<String, dynamic> json) {
  return _AddBalanceDataModel.fromJson(json);
}

/// @nodoc
mixin _$AddBalanceDataModel {
  String? get transactionId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AddBalanceDataModelCopyWith<AddBalanceDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddBalanceDataModelCopyWith<$Res> {
  factory $AddBalanceDataModelCopyWith(
          AddBalanceDataModel value, $Res Function(AddBalanceDataModel) then) =
      _$AddBalanceDataModelCopyWithImpl<$Res, AddBalanceDataModel>;
  @useResult
  $Res call({String? transactionId});
}

/// @nodoc
class _$AddBalanceDataModelCopyWithImpl<$Res, $Val extends AddBalanceDataModel>
    implements $AddBalanceDataModelCopyWith<$Res> {
  _$AddBalanceDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transactionId = freezed,
  }) {
    return _then(_value.copyWith(
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AddBalanceDataModelImplCopyWith<$Res>
    implements $AddBalanceDataModelCopyWith<$Res> {
  factory _$$AddBalanceDataModelImplCopyWith(_$AddBalanceDataModelImpl value,
          $Res Function(_$AddBalanceDataModelImpl) then) =
      __$$AddBalanceDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? transactionId});
}

/// @nodoc
class __$$AddBalanceDataModelImplCopyWithImpl<$Res>
    extends _$AddBalanceDataModelCopyWithImpl<$Res, _$AddBalanceDataModelImpl>
    implements _$$AddBalanceDataModelImplCopyWith<$Res> {
  __$$AddBalanceDataModelImplCopyWithImpl(_$AddBalanceDataModelImpl _value,
      $Res Function(_$AddBalanceDataModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transactionId = freezed,
  }) {
    return _then(_$AddBalanceDataModelImpl(
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AddBalanceDataModelImpl implements _AddBalanceDataModel {
  const _$AddBalanceDataModelImpl({this.transactionId});

  factory _$AddBalanceDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddBalanceDataModelImplFromJson(json);

  @override
  final String? transactionId;

  @override
  String toString() {
    return 'AddBalanceDataModel(transactionId: $transactionId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddBalanceDataModelImpl &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, transactionId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddBalanceDataModelImplCopyWith<_$AddBalanceDataModelImpl> get copyWith =>
      __$$AddBalanceDataModelImplCopyWithImpl<_$AddBalanceDataModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AddBalanceDataModelImplToJson(
      this,
    );
  }
}

abstract class _AddBalanceDataModel implements AddBalanceDataModel {
  const factory _AddBalanceDataModel({final String? transactionId}) =
      _$AddBalanceDataModelImpl;

  factory _AddBalanceDataModel.fromJson(Map<String, dynamic> json) =
      _$AddBalanceDataModelImpl.fromJson;

  @override
  String? get transactionId;
  @override
  @JsonKey(ignore: true)
  _$$AddBalanceDataModelImplCopyWith<_$AddBalanceDataModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PayUAddCustomerResponseModel _$PayUAddCustomerResponseModelFromJson(
    Map<String, dynamic> json) {
  return _PayUAddCustomerResponseModel.fromJson(json);
}

/// @nodoc
mixin _$PayUAddCustomerResponseModel {
  int? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  PayUAddCustomerDataModel? get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PayUAddCustomerResponseModelCopyWith<PayUAddCustomerResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PayUAddCustomerResponseModelCopyWith<$Res> {
  factory $PayUAddCustomerResponseModelCopyWith(
          PayUAddCustomerResponseModel value,
          $Res Function(PayUAddCustomerResponseModel) then) =
      _$PayUAddCustomerResponseModelCopyWithImpl<$Res,
          PayUAddCustomerResponseModel>;
  @useResult
  $Res call({int? status, String? message, PayUAddCustomerDataModel? data});

  $PayUAddCustomerDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$PayUAddCustomerResponseModelCopyWithImpl<$Res,
        $Val extends PayUAddCustomerResponseModel>
    implements $PayUAddCustomerResponseModelCopyWith<$Res> {
  _$PayUAddCustomerResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as PayUAddCustomerDataModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PayUAddCustomerDataModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $PayUAddCustomerDataModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PayUAddCustomerResponseModelImplCopyWith<$Res>
    implements $PayUAddCustomerResponseModelCopyWith<$Res> {
  factory _$$PayUAddCustomerResponseModelImplCopyWith(
          _$PayUAddCustomerResponseModelImpl value,
          $Res Function(_$PayUAddCustomerResponseModelImpl) then) =
      __$$PayUAddCustomerResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? status, String? message, PayUAddCustomerDataModel? data});

  @override
  $PayUAddCustomerDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$PayUAddCustomerResponseModelImplCopyWithImpl<$Res>
    extends _$PayUAddCustomerResponseModelCopyWithImpl<$Res,
        _$PayUAddCustomerResponseModelImpl>
    implements _$$PayUAddCustomerResponseModelImplCopyWith<$Res> {
  __$$PayUAddCustomerResponseModelImplCopyWithImpl(
      _$PayUAddCustomerResponseModelImpl _value,
      $Res Function(_$PayUAddCustomerResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_$PayUAddCustomerResponseModelImpl(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as PayUAddCustomerDataModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PayUAddCustomerResponseModelImpl
    implements _PayUAddCustomerResponseModel {
  const _$PayUAddCustomerResponseModelImpl(
      {this.status, this.message, this.data});

  factory _$PayUAddCustomerResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$PayUAddCustomerResponseModelImplFromJson(json);

  @override
  final int? status;
  @override
  final String? message;
  @override
  final PayUAddCustomerDataModel? data;

  @override
  String toString() {
    return 'PayUAddCustomerResponseModel(status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PayUAddCustomerResponseModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PayUAddCustomerResponseModelImplCopyWith<
          _$PayUAddCustomerResponseModelImpl>
      get copyWith => __$$PayUAddCustomerResponseModelImplCopyWithImpl<
          _$PayUAddCustomerResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PayUAddCustomerResponseModelImplToJson(
      this,
    );
  }
}

abstract class _PayUAddCustomerResponseModel
    implements PayUAddCustomerResponseModel {
  const factory _PayUAddCustomerResponseModel(
          {final int? status,
          final String? message,
          final PayUAddCustomerDataModel? data}) =
      _$PayUAddCustomerResponseModelImpl;

  factory _PayUAddCustomerResponseModel.fromJson(Map<String, dynamic> json) =
      _$PayUAddCustomerResponseModelImpl.fromJson;

  @override
  int? get status;
  @override
  String? get message;
  @override
  PayUAddCustomerDataModel? get data;
  @override
  @JsonKey(ignore: true)
  _$$PayUAddCustomerResponseModelImplCopyWith<
          _$PayUAddCustomerResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PayUAddCustomerDataModel _$PayUAddCustomerDataModelFromJson(
    Map<String, dynamic> json) {
  return _PayUAddCustomerDataModel.fromJson(json);
}

/// @nodoc
mixin _$PayUAddCustomerDataModel {
  String? get state => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PayUAddCustomerDataModelCopyWith<PayUAddCustomerDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PayUAddCustomerDataModelCopyWith<$Res> {
  factory $PayUAddCustomerDataModelCopyWith(PayUAddCustomerDataModel value,
          $Res Function(PayUAddCustomerDataModel) then) =
      _$PayUAddCustomerDataModelCopyWithImpl<$Res, PayUAddCustomerDataModel>;
  @useResult
  $Res call({String? state});
}

/// @nodoc
class _$PayUAddCustomerDataModelCopyWithImpl<$Res,
        $Val extends PayUAddCustomerDataModel>
    implements $PayUAddCustomerDataModelCopyWith<$Res> {
  _$PayUAddCustomerDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? state = freezed,
  }) {
    return _then(_value.copyWith(
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PayUAddCustomerDataModelImplCopyWith<$Res>
    implements $PayUAddCustomerDataModelCopyWith<$Res> {
  factory _$$PayUAddCustomerDataModelImplCopyWith(
          _$PayUAddCustomerDataModelImpl value,
          $Res Function(_$PayUAddCustomerDataModelImpl) then) =
      __$$PayUAddCustomerDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? state});
}

/// @nodoc
class __$$PayUAddCustomerDataModelImplCopyWithImpl<$Res>
    extends _$PayUAddCustomerDataModelCopyWithImpl<$Res,
        _$PayUAddCustomerDataModelImpl>
    implements _$$PayUAddCustomerDataModelImplCopyWith<$Res> {
  __$$PayUAddCustomerDataModelImplCopyWithImpl(
      _$PayUAddCustomerDataModelImpl _value,
      $Res Function(_$PayUAddCustomerDataModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? state = freezed,
  }) {
    return _then(_$PayUAddCustomerDataModelImpl(
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PayUAddCustomerDataModelImpl implements _PayUAddCustomerDataModel {
  const _$PayUAddCustomerDataModelImpl({this.state});

  factory _$PayUAddCustomerDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PayUAddCustomerDataModelImplFromJson(json);

  @override
  final String? state;

  @override
  String toString() {
    return 'PayUAddCustomerDataModel(state: $state)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PayUAddCustomerDataModelImpl &&
            (identical(other.state, state) || other.state == state));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, state);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PayUAddCustomerDataModelImplCopyWith<_$PayUAddCustomerDataModelImpl>
      get copyWith => __$$PayUAddCustomerDataModelImplCopyWithImpl<
          _$PayUAddCustomerDataModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PayUAddCustomerDataModelImplToJson(
      this,
    );
  }
}

abstract class _PayUAddCustomerDataModel implements PayUAddCustomerDataModel {
  const factory _PayUAddCustomerDataModel({final String? state}) =
      _$PayUAddCustomerDataModelImpl;

  factory _PayUAddCustomerDataModel.fromJson(Map<String, dynamic> json) =
      _$PayUAddCustomerDataModelImpl.fromJson;

  @override
  String? get state;
  @override
  @JsonKey(ignore: true)
  _$$PayUAddCustomerDataModelImplCopyWith<_$PayUAddCustomerDataModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

FetchAccountsResponseModel _$FetchAccountsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _FetchAccountsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$FetchAccountsResponseModel {
  int? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  List<UpiData>? get data => throw _privateConstructorUsedError;
  OptionsData? get options => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FetchAccountsResponseModelCopyWith<FetchAccountsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FetchAccountsResponseModelCopyWith<$Res> {
  factory $FetchAccountsResponseModelCopyWith(FetchAccountsResponseModel value,
          $Res Function(FetchAccountsResponseModel) then) =
      _$FetchAccountsResponseModelCopyWithImpl<$Res,
          FetchAccountsResponseModel>;
  @useResult
  $Res call(
      {int? status,
      String? message,
      List<UpiData>? data,
      OptionsData? options});

  $OptionsDataCopyWith<$Res>? get options;
}

/// @nodoc
class _$FetchAccountsResponseModelCopyWithImpl<$Res,
        $Val extends FetchAccountsResponseModel>
    implements $FetchAccountsResponseModelCopyWith<$Res> {
  _$FetchAccountsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
    Object? options = freezed,
  }) {
    return _then(_value.copyWith(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<UpiData>?,
      options: freezed == options
          ? _value.options
          : options // ignore: cast_nullable_to_non_nullable
              as OptionsData?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $OptionsDataCopyWith<$Res>? get options {
    if (_value.options == null) {
      return null;
    }

    return $OptionsDataCopyWith<$Res>(_value.options!, (value) {
      return _then(_value.copyWith(options: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FetchAccountsResponseModelImplCopyWith<$Res>
    implements $FetchAccountsResponseModelCopyWith<$Res> {
  factory _$$FetchAccountsResponseModelImplCopyWith(
          _$FetchAccountsResponseModelImpl value,
          $Res Function(_$FetchAccountsResponseModelImpl) then) =
      __$$FetchAccountsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? status,
      String? message,
      List<UpiData>? data,
      OptionsData? options});

  @override
  $OptionsDataCopyWith<$Res>? get options;
}

/// @nodoc
class __$$FetchAccountsResponseModelImplCopyWithImpl<$Res>
    extends _$FetchAccountsResponseModelCopyWithImpl<$Res,
        _$FetchAccountsResponseModelImpl>
    implements _$$FetchAccountsResponseModelImplCopyWith<$Res> {
  __$$FetchAccountsResponseModelImplCopyWithImpl(
      _$FetchAccountsResponseModelImpl _value,
      $Res Function(_$FetchAccountsResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
    Object? options = freezed,
  }) {
    return _then(_$FetchAccountsResponseModelImpl(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<UpiData>?,
      options: freezed == options
          ? _value.options
          : options // ignore: cast_nullable_to_non_nullable
              as OptionsData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FetchAccountsResponseModelImpl implements _FetchAccountsResponseModel {
  const _$FetchAccountsResponseModelImpl(
      {this.status, this.message, final List<UpiData>? data, this.options})
      : _data = data;

  factory _$FetchAccountsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$FetchAccountsResponseModelImplFromJson(json);

  @override
  final int? status;
  @override
  final String? message;
  final List<UpiData>? _data;
  @override
  List<UpiData>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final OptionsData? options;

  @override
  String toString() {
    return 'FetchAccountsResponseModel(status: $status, message: $message, data: $data, options: $options)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchAccountsResponseModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.options, options) || other.options == options));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message,
      const DeepCollectionEquality().hash(_data), options);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchAccountsResponseModelImplCopyWith<_$FetchAccountsResponseModelImpl>
      get copyWith => __$$FetchAccountsResponseModelImplCopyWithImpl<
          _$FetchAccountsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FetchAccountsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _FetchAccountsResponseModel
    implements FetchAccountsResponseModel {
  const factory _FetchAccountsResponseModel(
      {final int? status,
      final String? message,
      final List<UpiData>? data,
      final OptionsData? options}) = _$FetchAccountsResponseModelImpl;

  factory _FetchAccountsResponseModel.fromJson(Map<String, dynamic> json) =
      _$FetchAccountsResponseModelImpl.fromJson;

  @override
  int? get status;
  @override
  String? get message;
  @override
  List<UpiData>? get data;
  @override
  OptionsData? get options;
  @override
  @JsonKey(ignore: true)
  _$$FetchAccountsResponseModelImplCopyWith<_$FetchAccountsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

OptionsData _$OptionsDataFromJson(Map<String, dynamic> json) {
  return _OptionsData.fromJson(json);
}

/// @nodoc
mixin _$OptionsData {
  bool? get upiWithdrawals => throw _privateConstructorUsedError;
  bool? get bankWithdrawals => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OptionsDataCopyWith<OptionsData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OptionsDataCopyWith<$Res> {
  factory $OptionsDataCopyWith(
          OptionsData value, $Res Function(OptionsData) then) =
      _$OptionsDataCopyWithImpl<$Res, OptionsData>;
  @useResult
  $Res call({bool? upiWithdrawals, bool? bankWithdrawals});
}

/// @nodoc
class _$OptionsDataCopyWithImpl<$Res, $Val extends OptionsData>
    implements $OptionsDataCopyWith<$Res> {
  _$OptionsDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? upiWithdrawals = freezed,
    Object? bankWithdrawals = freezed,
  }) {
    return _then(_value.copyWith(
      upiWithdrawals: freezed == upiWithdrawals
          ? _value.upiWithdrawals
          : upiWithdrawals // ignore: cast_nullable_to_non_nullable
              as bool?,
      bankWithdrawals: freezed == bankWithdrawals
          ? _value.bankWithdrawals
          : bankWithdrawals // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OptionsDataImplCopyWith<$Res>
    implements $OptionsDataCopyWith<$Res> {
  factory _$$OptionsDataImplCopyWith(
          _$OptionsDataImpl value, $Res Function(_$OptionsDataImpl) then) =
      __$$OptionsDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool? upiWithdrawals, bool? bankWithdrawals});
}

/// @nodoc
class __$$OptionsDataImplCopyWithImpl<$Res>
    extends _$OptionsDataCopyWithImpl<$Res, _$OptionsDataImpl>
    implements _$$OptionsDataImplCopyWith<$Res> {
  __$$OptionsDataImplCopyWithImpl(
      _$OptionsDataImpl _value, $Res Function(_$OptionsDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? upiWithdrawals = freezed,
    Object? bankWithdrawals = freezed,
  }) {
    return _then(_$OptionsDataImpl(
      upiWithdrawals: freezed == upiWithdrawals
          ? _value.upiWithdrawals
          : upiWithdrawals // ignore: cast_nullable_to_non_nullable
              as bool?,
      bankWithdrawals: freezed == bankWithdrawals
          ? _value.bankWithdrawals
          : bankWithdrawals // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OptionsDataImpl implements _OptionsData {
  const _$OptionsDataImpl({this.upiWithdrawals, this.bankWithdrawals});

  factory _$OptionsDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$OptionsDataImplFromJson(json);

  @override
  final bool? upiWithdrawals;
  @override
  final bool? bankWithdrawals;

  @override
  String toString() {
    return 'OptionsData(upiWithdrawals: $upiWithdrawals, bankWithdrawals: $bankWithdrawals)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OptionsDataImpl &&
            (identical(other.upiWithdrawals, upiWithdrawals) ||
                other.upiWithdrawals == upiWithdrawals) &&
            (identical(other.bankWithdrawals, bankWithdrawals) ||
                other.bankWithdrawals == bankWithdrawals));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, upiWithdrawals, bankWithdrawals);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OptionsDataImplCopyWith<_$OptionsDataImpl> get copyWith =>
      __$$OptionsDataImplCopyWithImpl<_$OptionsDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OptionsDataImplToJson(
      this,
    );
  }
}

abstract class _OptionsData implements OptionsData {
  const factory _OptionsData(
      {final bool? upiWithdrawals,
      final bool? bankWithdrawals}) = _$OptionsDataImpl;

  factory _OptionsData.fromJson(Map<String, dynamic> json) =
      _$OptionsDataImpl.fromJson;

  @override
  bool? get upiWithdrawals;
  @override
  bool? get bankWithdrawals;
  @override
  @JsonKey(ignore: true)
  _$$OptionsDataImplCopyWith<_$OptionsDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UpiData _$UpiDataFromJson(Map<String, dynamic> json) {
  return _UpiData.fromJson(json);
}

/// @nodoc
mixin _$UpiData {
  String? get id => throw _privateConstructorUsedError;
  String? get accountType => throw _privateConstructorUsedError;
  String? get accountNumber => throw _privateConstructorUsedError;
  String? get bankName => throw _privateConstructorUsedError;
  String? get ifscCode => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get fullName => throw _privateConstructorUsedError;
  bool? get primaryAccount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpiDataCopyWith<UpiData> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpiDataCopyWith<$Res> {
  factory $UpiDataCopyWith(UpiData value, $Res Function(UpiData) then) =
      _$UpiDataCopyWithImpl<$Res, UpiData>;
  @useResult
  $Res call(
      {String? id,
      String? accountType,
      String? accountNumber,
      String? bankName,
      String? ifscCode,
      String? name,
      String? fullName,
      bool? primaryAccount});
}

/// @nodoc
class _$UpiDataCopyWithImpl<$Res, $Val extends UpiData>
    implements $UpiDataCopyWith<$Res> {
  _$UpiDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? accountType = freezed,
    Object? accountNumber = freezed,
    Object? bankName = freezed,
    Object? ifscCode = freezed,
    Object? name = freezed,
    Object? fullName = freezed,
    Object? primaryAccount = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      accountType: freezed == accountType
          ? _value.accountType
          : accountType // ignore: cast_nullable_to_non_nullable
              as String?,
      accountNumber: freezed == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      bankName: freezed == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String?,
      ifscCode: freezed == ifscCode
          ? _value.ifscCode
          : ifscCode // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      primaryAccount: freezed == primaryAccount
          ? _value.primaryAccount
          : primaryAccount // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpiDataImplCopyWith<$Res> implements $UpiDataCopyWith<$Res> {
  factory _$$UpiDataImplCopyWith(
          _$UpiDataImpl value, $Res Function(_$UpiDataImpl) then) =
      __$$UpiDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? accountType,
      String? accountNumber,
      String? bankName,
      String? ifscCode,
      String? name,
      String? fullName,
      bool? primaryAccount});
}

/// @nodoc
class __$$UpiDataImplCopyWithImpl<$Res>
    extends _$UpiDataCopyWithImpl<$Res, _$UpiDataImpl>
    implements _$$UpiDataImplCopyWith<$Res> {
  __$$UpiDataImplCopyWithImpl(
      _$UpiDataImpl _value, $Res Function(_$UpiDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? accountType = freezed,
    Object? accountNumber = freezed,
    Object? bankName = freezed,
    Object? ifscCode = freezed,
    Object? name = freezed,
    Object? fullName = freezed,
    Object? primaryAccount = freezed,
  }) {
    return _then(_$UpiDataImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      accountType: freezed == accountType
          ? _value.accountType
          : accountType // ignore: cast_nullable_to_non_nullable
              as String?,
      accountNumber: freezed == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      bankName: freezed == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String?,
      ifscCode: freezed == ifscCode
          ? _value.ifscCode
          : ifscCode // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      primaryAccount: freezed == primaryAccount
          ? _value.primaryAccount
          : primaryAccount // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpiDataImpl implements _UpiData {
  const _$UpiDataImpl(
      {this.id,
      this.accountType,
      this.accountNumber,
      this.bankName,
      this.ifscCode,
      this.name,
      this.fullName,
      this.primaryAccount});

  factory _$UpiDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpiDataImplFromJson(json);

  @override
  final String? id;
  @override
  final String? accountType;
  @override
  final String? accountNumber;
  @override
  final String? bankName;
  @override
  final String? ifscCode;
  @override
  final String? name;
  @override
  final String? fullName;
  @override
  final bool? primaryAccount;

  @override
  String toString() {
    return 'UpiData(id: $id, accountType: $accountType, accountNumber: $accountNumber, bankName: $bankName, ifscCode: $ifscCode, name: $name, fullName: $fullName, primaryAccount: $primaryAccount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpiDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.accountType, accountType) ||
                other.accountType == accountType) &&
            (identical(other.accountNumber, accountNumber) ||
                other.accountNumber == accountNumber) &&
            (identical(other.bankName, bankName) ||
                other.bankName == bankName) &&
            (identical(other.ifscCode, ifscCode) ||
                other.ifscCode == ifscCode) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.primaryAccount, primaryAccount) ||
                other.primaryAccount == primaryAccount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, accountType, accountNumber,
      bankName, ifscCode, name, fullName, primaryAccount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpiDataImplCopyWith<_$UpiDataImpl> get copyWith =>
      __$$UpiDataImplCopyWithImpl<_$UpiDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpiDataImplToJson(
      this,
    );
  }
}

abstract class _UpiData implements UpiData {
  const factory _UpiData(
      {final String? id,
      final String? accountType,
      final String? accountNumber,
      final String? bankName,
      final String? ifscCode,
      final String? name,
      final String? fullName,
      final bool? primaryAccount}) = _$UpiDataImpl;

  factory _UpiData.fromJson(Map<String, dynamic> json) = _$UpiDataImpl.fromJson;

  @override
  String? get id;
  @override
  String? get accountType;
  @override
  String? get accountNumber;
  @override
  String? get bankName;
  @override
  String? get ifscCode;
  @override
  String? get name;
  @override
  String? get fullName;
  @override
  bool? get primaryAccount;
  @override
  @JsonKey(ignore: true)
  _$$UpiDataImplCopyWith<_$UpiDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FetchTransactionsResponseModel _$FetchTransactionsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _FetchTransactionsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$FetchTransactionsResponseModel {
  int? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  List<TransactionDataModel>? get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FetchTransactionsResponseModelCopyWith<FetchTransactionsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FetchTransactionsResponseModelCopyWith<$Res> {
  factory $FetchTransactionsResponseModelCopyWith(
          FetchTransactionsResponseModel value,
          $Res Function(FetchTransactionsResponseModel) then) =
      _$FetchTransactionsResponseModelCopyWithImpl<$Res,
          FetchTransactionsResponseModel>;
  @useResult
  $Res call({int? status, String? message, List<TransactionDataModel>? data});
}

/// @nodoc
class _$FetchTransactionsResponseModelCopyWithImpl<$Res,
        $Val extends FetchTransactionsResponseModel>
    implements $FetchTransactionsResponseModelCopyWith<$Res> {
  _$FetchTransactionsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<TransactionDataModel>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FetchTransactionsResponseModelImplCopyWith<$Res>
    implements $FetchTransactionsResponseModelCopyWith<$Res> {
  factory _$$FetchTransactionsResponseModelImplCopyWith(
          _$FetchTransactionsResponseModelImpl value,
          $Res Function(_$FetchTransactionsResponseModelImpl) then) =
      __$$FetchTransactionsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? status, String? message, List<TransactionDataModel>? data});
}

/// @nodoc
class __$$FetchTransactionsResponseModelImplCopyWithImpl<$Res>
    extends _$FetchTransactionsResponseModelCopyWithImpl<$Res,
        _$FetchTransactionsResponseModelImpl>
    implements _$$FetchTransactionsResponseModelImplCopyWith<$Res> {
  __$$FetchTransactionsResponseModelImplCopyWithImpl(
      _$FetchTransactionsResponseModelImpl _value,
      $Res Function(_$FetchTransactionsResponseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_$FetchTransactionsResponseModelImpl(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<TransactionDataModel>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FetchTransactionsResponseModelImpl
    implements _FetchTransactionsResponseModel {
  const _$FetchTransactionsResponseModelImpl(
      {this.status, this.message, final List<TransactionDataModel>? data})
      : _data = data;

  factory _$FetchTransactionsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$FetchTransactionsResponseModelImplFromJson(json);

  @override
  final int? status;
  @override
  final String? message;
  final List<TransactionDataModel>? _data;
  @override
  List<TransactionDataModel>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'FetchTransactionsResponseModel(status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchTransactionsResponseModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, status, message, const DeepCollectionEquality().hash(_data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchTransactionsResponseModelImplCopyWith<
          _$FetchTransactionsResponseModelImpl>
      get copyWith => __$$FetchTransactionsResponseModelImplCopyWithImpl<
          _$FetchTransactionsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FetchTransactionsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _FetchTransactionsResponseModel
    implements FetchTransactionsResponseModel {
  const factory _FetchTransactionsResponseModel(
          {final int? status,
          final String? message,
          final List<TransactionDataModel>? data}) =
      _$FetchTransactionsResponseModelImpl;

  factory _FetchTransactionsResponseModel.fromJson(Map<String, dynamic> json) =
      _$FetchTransactionsResponseModelImpl.fromJson;

  @override
  int? get status;
  @override
  String? get message;
  @override
  List<TransactionDataModel>? get data;
  @override
  @JsonKey(ignore: true)
  _$$FetchTransactionsResponseModelImplCopyWith<
          _$FetchTransactionsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TransactionDataModel _$TransactionDataModelFromJson(Map<String, dynamic> json) {
  return _TransactionDataModel.fromJson(json);
}

/// @nodoc
mixin _$TransactionDataModel {
  @JsonKey(name: '_id')
  String? get id => throw _privateConstructorUsedError;
  String? get userTitle => throw _privateConstructorUsedError;
  String? get hostTitle => throw _privateConstructorUsedError;
  String? get transactionType => throw _privateConstructorUsedError;
  String? get paymentStatus => throw _privateConstructorUsedError;
  dynamic get userId => throw _privateConstructorUsedError;
  dynamic get hostId => throw _privateConstructorUsedError;
  dynamic get bookingId => throw _privateConstructorUsedError;
  dynamic get withdrawTransactionId => throw _privateConstructorUsedError;
  String? get withdrawStatus => throw _privateConstructorUsedError;
  String? get failedReason => throw _privateConstructorUsedError;
  String? get orderId => throw _privateConstructorUsedError;
  String? get paymentId => throw _privateConstructorUsedError;
  dynamic get amount => throw _privateConstructorUsedError;
  List<AmountDetailsModel>? get logs => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  PaymentDetailModel? get paymentDetails => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransactionDataModelCopyWith<TransactionDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionDataModelCopyWith<$Res> {
  factory $TransactionDataModelCopyWith(TransactionDataModel value,
          $Res Function(TransactionDataModel) then) =
      _$TransactionDataModelCopyWithImpl<$Res, TransactionDataModel>;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String? id,
      String? userTitle,
      String? hostTitle,
      String? transactionType,
      String? paymentStatus,
      dynamic userId,
      dynamic hostId,
      dynamic bookingId,
      dynamic withdrawTransactionId,
      String? withdrawStatus,
      String? failedReason,
      String? orderId,
      String? paymentId,
      dynamic amount,
      List<AmountDetailsModel>? logs,
      DateTime? createdAt,
      PaymentDetailModel? paymentDetails});

  $PaymentDetailModelCopyWith<$Res>? get paymentDetails;
}

/// @nodoc
class _$TransactionDataModelCopyWithImpl<$Res,
        $Val extends TransactionDataModel>
    implements $TransactionDataModelCopyWith<$Res> {
  _$TransactionDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userTitle = freezed,
    Object? hostTitle = freezed,
    Object? transactionType = freezed,
    Object? paymentStatus = freezed,
    Object? userId = freezed,
    Object? hostId = freezed,
    Object? bookingId = freezed,
    Object? withdrawTransactionId = freezed,
    Object? withdrawStatus = freezed,
    Object? failedReason = freezed,
    Object? orderId = freezed,
    Object? paymentId = freezed,
    Object? amount = freezed,
    Object? logs = freezed,
    Object? createdAt = freezed,
    Object? paymentDetails = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userTitle: freezed == userTitle
          ? _value.userTitle
          : userTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      hostTitle: freezed == hostTitle
          ? _value.hostTitle
          : hostTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionType: freezed == transactionType
          ? _value.transactionType
          : transactionType // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentStatus: freezed == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      hostId: freezed == hostId
          ? _value.hostId
          : hostId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      bookingId: freezed == bookingId
          ? _value.bookingId
          : bookingId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      withdrawTransactionId: freezed == withdrawTransactionId
          ? _value.withdrawTransactionId
          : withdrawTransactionId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      withdrawStatus: freezed == withdrawStatus
          ? _value.withdrawStatus
          : withdrawStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      failedReason: freezed == failedReason
          ? _value.failedReason
          : failedReason // ignore: cast_nullable_to_non_nullable
              as String?,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentId: freezed == paymentId
          ? _value.paymentId
          : paymentId // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      logs: freezed == logs
          ? _value.logs
          : logs // ignore: cast_nullable_to_non_nullable
              as List<AmountDetailsModel>?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      paymentDetails: freezed == paymentDetails
          ? _value.paymentDetails
          : paymentDetails // ignore: cast_nullable_to_non_nullable
              as PaymentDetailModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PaymentDetailModelCopyWith<$Res>? get paymentDetails {
    if (_value.paymentDetails == null) {
      return null;
    }

    return $PaymentDetailModelCopyWith<$Res>(_value.paymentDetails!, (value) {
      return _then(_value.copyWith(paymentDetails: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TransactionDataModelImplCopyWith<$Res>
    implements $TransactionDataModelCopyWith<$Res> {
  factory _$$TransactionDataModelImplCopyWith(_$TransactionDataModelImpl value,
          $Res Function(_$TransactionDataModelImpl) then) =
      __$$TransactionDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String? id,
      String? userTitle,
      String? hostTitle,
      String? transactionType,
      String? paymentStatus,
      dynamic userId,
      dynamic hostId,
      dynamic bookingId,
      dynamic withdrawTransactionId,
      String? withdrawStatus,
      String? failedReason,
      String? orderId,
      String? paymentId,
      dynamic amount,
      List<AmountDetailsModel>? logs,
      DateTime? createdAt,
      PaymentDetailModel? paymentDetails});

  @override
  $PaymentDetailModelCopyWith<$Res>? get paymentDetails;
}

/// @nodoc
class __$$TransactionDataModelImplCopyWithImpl<$Res>
    extends _$TransactionDataModelCopyWithImpl<$Res, _$TransactionDataModelImpl>
    implements _$$TransactionDataModelImplCopyWith<$Res> {
  __$$TransactionDataModelImplCopyWithImpl(_$TransactionDataModelImpl _value,
      $Res Function(_$TransactionDataModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userTitle = freezed,
    Object? hostTitle = freezed,
    Object? transactionType = freezed,
    Object? paymentStatus = freezed,
    Object? userId = freezed,
    Object? hostId = freezed,
    Object? bookingId = freezed,
    Object? withdrawTransactionId = freezed,
    Object? withdrawStatus = freezed,
    Object? failedReason = freezed,
    Object? orderId = freezed,
    Object? paymentId = freezed,
    Object? amount = freezed,
    Object? logs = freezed,
    Object? createdAt = freezed,
    Object? paymentDetails = freezed,
  }) {
    return _then(_$TransactionDataModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userTitle: freezed == userTitle
          ? _value.userTitle
          : userTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      hostTitle: freezed == hostTitle
          ? _value.hostTitle
          : hostTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionType: freezed == transactionType
          ? _value.transactionType
          : transactionType // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentStatus: freezed == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      hostId: freezed == hostId
          ? _value.hostId
          : hostId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      bookingId: freezed == bookingId
          ? _value.bookingId
          : bookingId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      withdrawTransactionId: freezed == withdrawTransactionId
          ? _value.withdrawTransactionId
          : withdrawTransactionId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      withdrawStatus: freezed == withdrawStatus
          ? _value.withdrawStatus
          : withdrawStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      failedReason: freezed == failedReason
          ? _value.failedReason
          : failedReason // ignore: cast_nullable_to_non_nullable
              as String?,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentId: freezed == paymentId
          ? _value.paymentId
          : paymentId // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      logs: freezed == logs
          ? _value._logs
          : logs // ignore: cast_nullable_to_non_nullable
              as List<AmountDetailsModel>?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      paymentDetails: freezed == paymentDetails
          ? _value.paymentDetails
          : paymentDetails // ignore: cast_nullable_to_non_nullable
              as PaymentDetailModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionDataModelImpl implements _TransactionDataModel {
  const _$TransactionDataModelImpl(
      {@JsonKey(name: '_id') this.id,
      this.userTitle,
      this.hostTitle,
      this.transactionType,
      this.paymentStatus,
      this.userId,
      this.hostId,
      this.bookingId,
      this.withdrawTransactionId,
      this.withdrawStatus,
      this.failedReason,
      this.orderId,
      this.paymentId,
      this.amount,
      final List<AmountDetailsModel>? logs,
      this.createdAt,
      this.paymentDetails})
      : _logs = logs;

  factory _$TransactionDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionDataModelImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String? id;
  @override
  final String? userTitle;
  @override
  final String? hostTitle;
  @override
  final String? transactionType;
  @override
  final String? paymentStatus;
  @override
  final dynamic userId;
  @override
  final dynamic hostId;
  @override
  final dynamic bookingId;
  @override
  final dynamic withdrawTransactionId;
  @override
  final String? withdrawStatus;
  @override
  final String? failedReason;
  @override
  final String? orderId;
  @override
  final String? paymentId;
  @override
  final dynamic amount;
  final List<AmountDetailsModel>? _logs;
  @override
  List<AmountDetailsModel>? get logs {
    final value = _logs;
    if (value == null) return null;
    if (_logs is EqualUnmodifiableListView) return _logs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final DateTime? createdAt;
  @override
  final PaymentDetailModel? paymentDetails;

  @override
  String toString() {
    return 'TransactionDataModel(id: $id, userTitle: $userTitle, hostTitle: $hostTitle, transactionType: $transactionType, paymentStatus: $paymentStatus, userId: $userId, hostId: $hostId, bookingId: $bookingId, withdrawTransactionId: $withdrawTransactionId, withdrawStatus: $withdrawStatus, failedReason: $failedReason, orderId: $orderId, paymentId: $paymentId, amount: $amount, logs: $logs, createdAt: $createdAt, paymentDetails: $paymentDetails)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionDataModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userTitle, userTitle) ||
                other.userTitle == userTitle) &&
            (identical(other.hostTitle, hostTitle) ||
                other.hostTitle == hostTitle) &&
            (identical(other.transactionType, transactionType) ||
                other.transactionType == transactionType) &&
            (identical(other.paymentStatus, paymentStatus) ||
                other.paymentStatus == paymentStatus) &&
            const DeepCollectionEquality().equals(other.userId, userId) &&
            const DeepCollectionEquality().equals(other.hostId, hostId) &&
            const DeepCollectionEquality().equals(other.bookingId, bookingId) &&
            const DeepCollectionEquality()
                .equals(other.withdrawTransactionId, withdrawTransactionId) &&
            (identical(other.withdrawStatus, withdrawStatus) ||
                other.withdrawStatus == withdrawStatus) &&
            (identical(other.failedReason, failedReason) ||
                other.failedReason == failedReason) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId) &&
            const DeepCollectionEquality().equals(other.amount, amount) &&
            const DeepCollectionEquality().equals(other._logs, _logs) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.paymentDetails, paymentDetails) ||
                other.paymentDetails == paymentDetails));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userTitle,
      hostTitle,
      transactionType,
      paymentStatus,
      const DeepCollectionEquality().hash(userId),
      const DeepCollectionEquality().hash(hostId),
      const DeepCollectionEquality().hash(bookingId),
      const DeepCollectionEquality().hash(withdrawTransactionId),
      withdrawStatus,
      failedReason,
      orderId,
      paymentId,
      const DeepCollectionEquality().hash(amount),
      const DeepCollectionEquality().hash(_logs),
      createdAt,
      paymentDetails);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionDataModelImplCopyWith<_$TransactionDataModelImpl>
      get copyWith =>
          __$$TransactionDataModelImplCopyWithImpl<_$TransactionDataModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionDataModelImplToJson(
      this,
    );
  }
}

abstract class _TransactionDataModel implements TransactionDataModel {
  const factory _TransactionDataModel(
      {@JsonKey(name: '_id') final String? id,
      final String? userTitle,
      final String? hostTitle,
      final String? transactionType,
      final String? paymentStatus,
      final dynamic userId,
      final dynamic hostId,
      final dynamic bookingId,
      final dynamic withdrawTransactionId,
      final String? withdrawStatus,
      final String? failedReason,
      final String? orderId,
      final String? paymentId,
      final dynamic amount,
      final List<AmountDetailsModel>? logs,
      final DateTime? createdAt,
      final PaymentDetailModel? paymentDetails}) = _$TransactionDataModelImpl;

  factory _TransactionDataModel.fromJson(Map<String, dynamic> json) =
      _$TransactionDataModelImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String? get id;
  @override
  String? get userTitle;
  @override
  String? get hostTitle;
  @override
  String? get transactionType;
  @override
  String? get paymentStatus;
  @override
  dynamic get userId;
  @override
  dynamic get hostId;
  @override
  dynamic get bookingId;
  @override
  dynamic get withdrawTransactionId;
  @override
  String? get withdrawStatus;
  @override
  String? get failedReason;
  @override
  String? get orderId;
  @override
  String? get paymentId;
  @override
  dynamic get amount;
  @override
  List<AmountDetailsModel>? get logs;
  @override
  DateTime? get createdAt;
  @override
  PaymentDetailModel? get paymentDetails;
  @override
  @JsonKey(ignore: true)
  _$$TransactionDataModelImplCopyWith<_$TransactionDataModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PaymentDetailModel _$PaymentDetailModelFromJson(Map<String, dynamic> json) {
  return _PaymentDetailModel.fromJson(json);
}

/// @nodoc
mixin _$PaymentDetailModel {
  dynamic get amount => throw _privateConstructorUsedError;
  dynamic get discount => throw _privateConstructorUsedError;
  bool? get discountByAdmin => throw _privateConstructorUsedError;
  dynamic get unitGstPercentage => throw _privateConstructorUsedError;
  dynamic get unitGst => throw _privateConstructorUsedError;
  dynamic get platformCharges => throw _privateConstructorUsedError;
  dynamic get platformGstPercentage => throw _privateConstructorUsedError;
  dynamic get platformChargesBase => throw _privateConstructorUsedError;
  dynamic get platformChargesGst => throw _privateConstructorUsedError;
  dynamic get walletDeduction => throw _privateConstructorUsedError;
  dynamic get subTotal => throw _privateConstructorUsedError;
  dynamic get refundedAmount => throw _privateConstructorUsedError;
  dynamic get chargePercentage => throw _privateConstructorUsedError;
  dynamic get chargeAmount => throw _privateConstructorUsedError;
  dynamic get chargeGst => throw _privateConstructorUsedError;
  dynamic get outwardBaseAmount => throw _privateConstructorUsedError;
  dynamic get outwardGst => throw _privateConstructorUsedError;
  dynamic get outwardAmount => throw _privateConstructorUsedError;
  dynamic get profitExcludingItc => throw _privateConstructorUsedError;
  dynamic get profitIncludingItc => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PaymentDetailModelCopyWith<PaymentDetailModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentDetailModelCopyWith<$Res> {
  factory $PaymentDetailModelCopyWith(
          PaymentDetailModel value, $Res Function(PaymentDetailModel) then) =
      _$PaymentDetailModelCopyWithImpl<$Res, PaymentDetailModel>;
  @useResult
  $Res call(
      {dynamic amount,
      dynamic discount,
      bool? discountByAdmin,
      dynamic unitGstPercentage,
      dynamic unitGst,
      dynamic platformCharges,
      dynamic platformGstPercentage,
      dynamic platformChargesBase,
      dynamic platformChargesGst,
      dynamic walletDeduction,
      dynamic subTotal,
      dynamic refundedAmount,
      dynamic chargePercentage,
      dynamic chargeAmount,
      dynamic chargeGst,
      dynamic outwardBaseAmount,
      dynamic outwardGst,
      dynamic outwardAmount,
      dynamic profitExcludingItc,
      dynamic profitIncludingItc});
}

/// @nodoc
class _$PaymentDetailModelCopyWithImpl<$Res, $Val extends PaymentDetailModel>
    implements $PaymentDetailModelCopyWith<$Res> {
  _$PaymentDetailModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? discount = freezed,
    Object? discountByAdmin = freezed,
    Object? unitGstPercentage = freezed,
    Object? unitGst = freezed,
    Object? platformCharges = freezed,
    Object? platformGstPercentage = freezed,
    Object? platformChargesBase = freezed,
    Object? platformChargesGst = freezed,
    Object? walletDeduction = freezed,
    Object? subTotal = freezed,
    Object? refundedAmount = freezed,
    Object? chargePercentage = freezed,
    Object? chargeAmount = freezed,
    Object? chargeGst = freezed,
    Object? outwardBaseAmount = freezed,
    Object? outwardGst = freezed,
    Object? outwardAmount = freezed,
    Object? profitExcludingItc = freezed,
    Object? profitIncludingItc = freezed,
  }) {
    return _then(_value.copyWith(
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      discount: freezed == discount
          ? _value.discount
          : discount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      discountByAdmin: freezed == discountByAdmin
          ? _value.discountByAdmin
          : discountByAdmin // ignore: cast_nullable_to_non_nullable
              as bool?,
      unitGstPercentage: freezed == unitGstPercentage
          ? _value.unitGstPercentage
          : unitGstPercentage // ignore: cast_nullable_to_non_nullable
              as dynamic,
      unitGst: freezed == unitGst
          ? _value.unitGst
          : unitGst // ignore: cast_nullable_to_non_nullable
              as dynamic,
      platformCharges: freezed == platformCharges
          ? _value.platformCharges
          : platformCharges // ignore: cast_nullable_to_non_nullable
              as dynamic,
      platformGstPercentage: freezed == platformGstPercentage
          ? _value.platformGstPercentage
          : platformGstPercentage // ignore: cast_nullable_to_non_nullable
              as dynamic,
      platformChargesBase: freezed == platformChargesBase
          ? _value.platformChargesBase
          : platformChargesBase // ignore: cast_nullable_to_non_nullable
              as dynamic,
      platformChargesGst: freezed == platformChargesGst
          ? _value.platformChargesGst
          : platformChargesGst // ignore: cast_nullable_to_non_nullable
              as dynamic,
      walletDeduction: freezed == walletDeduction
          ? _value.walletDeduction
          : walletDeduction // ignore: cast_nullable_to_non_nullable
              as dynamic,
      subTotal: freezed == subTotal
          ? _value.subTotal
          : subTotal // ignore: cast_nullable_to_non_nullable
              as dynamic,
      refundedAmount: freezed == refundedAmount
          ? _value.refundedAmount
          : refundedAmount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      chargePercentage: freezed == chargePercentage
          ? _value.chargePercentage
          : chargePercentage // ignore: cast_nullable_to_non_nullable
              as dynamic,
      chargeAmount: freezed == chargeAmount
          ? _value.chargeAmount
          : chargeAmount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      chargeGst: freezed == chargeGst
          ? _value.chargeGst
          : chargeGst // ignore: cast_nullable_to_non_nullable
              as dynamic,
      outwardBaseAmount: freezed == outwardBaseAmount
          ? _value.outwardBaseAmount
          : outwardBaseAmount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      outwardGst: freezed == outwardGst
          ? _value.outwardGst
          : outwardGst // ignore: cast_nullable_to_non_nullable
              as dynamic,
      outwardAmount: freezed == outwardAmount
          ? _value.outwardAmount
          : outwardAmount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      profitExcludingItc: freezed == profitExcludingItc
          ? _value.profitExcludingItc
          : profitExcludingItc // ignore: cast_nullable_to_non_nullable
              as dynamic,
      profitIncludingItc: freezed == profitIncludingItc
          ? _value.profitIncludingItc
          : profitIncludingItc // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentDetailModelImplCopyWith<$Res>
    implements $PaymentDetailModelCopyWith<$Res> {
  factory _$$PaymentDetailModelImplCopyWith(_$PaymentDetailModelImpl value,
          $Res Function(_$PaymentDetailModelImpl) then) =
      __$$PaymentDetailModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {dynamic amount,
      dynamic discount,
      bool? discountByAdmin,
      dynamic unitGstPercentage,
      dynamic unitGst,
      dynamic platformCharges,
      dynamic platformGstPercentage,
      dynamic platformChargesBase,
      dynamic platformChargesGst,
      dynamic walletDeduction,
      dynamic subTotal,
      dynamic refundedAmount,
      dynamic chargePercentage,
      dynamic chargeAmount,
      dynamic chargeGst,
      dynamic outwardBaseAmount,
      dynamic outwardGst,
      dynamic outwardAmount,
      dynamic profitExcludingItc,
      dynamic profitIncludingItc});
}

/// @nodoc
class __$$PaymentDetailModelImplCopyWithImpl<$Res>
    extends _$PaymentDetailModelCopyWithImpl<$Res, _$PaymentDetailModelImpl>
    implements _$$PaymentDetailModelImplCopyWith<$Res> {
  __$$PaymentDetailModelImplCopyWithImpl(_$PaymentDetailModelImpl _value,
      $Res Function(_$PaymentDetailModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? discount = freezed,
    Object? discountByAdmin = freezed,
    Object? unitGstPercentage = freezed,
    Object? unitGst = freezed,
    Object? platformCharges = freezed,
    Object? platformGstPercentage = freezed,
    Object? platformChargesBase = freezed,
    Object? platformChargesGst = freezed,
    Object? walletDeduction = freezed,
    Object? subTotal = freezed,
    Object? refundedAmount = freezed,
    Object? chargePercentage = freezed,
    Object? chargeAmount = freezed,
    Object? chargeGst = freezed,
    Object? outwardBaseAmount = freezed,
    Object? outwardGst = freezed,
    Object? outwardAmount = freezed,
    Object? profitExcludingItc = freezed,
    Object? profitIncludingItc = freezed,
  }) {
    return _then(_$PaymentDetailModelImpl(
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      discount: freezed == discount
          ? _value.discount
          : discount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      discountByAdmin: freezed == discountByAdmin
          ? _value.discountByAdmin
          : discountByAdmin // ignore: cast_nullable_to_non_nullable
              as bool?,
      unitGstPercentage: freezed == unitGstPercentage
          ? _value.unitGstPercentage
          : unitGstPercentage // ignore: cast_nullable_to_non_nullable
              as dynamic,
      unitGst: freezed == unitGst
          ? _value.unitGst
          : unitGst // ignore: cast_nullable_to_non_nullable
              as dynamic,
      platformCharges: freezed == platformCharges
          ? _value.platformCharges
          : platformCharges // ignore: cast_nullable_to_non_nullable
              as dynamic,
      platformGstPercentage: freezed == platformGstPercentage
          ? _value.platformGstPercentage
          : platformGstPercentage // ignore: cast_nullable_to_non_nullable
              as dynamic,
      platformChargesBase: freezed == platformChargesBase
          ? _value.platformChargesBase
          : platformChargesBase // ignore: cast_nullable_to_non_nullable
              as dynamic,
      platformChargesGst: freezed == platformChargesGst
          ? _value.platformChargesGst
          : platformChargesGst // ignore: cast_nullable_to_non_nullable
              as dynamic,
      walletDeduction: freezed == walletDeduction
          ? _value.walletDeduction
          : walletDeduction // ignore: cast_nullable_to_non_nullable
              as dynamic,
      subTotal: freezed == subTotal
          ? _value.subTotal
          : subTotal // ignore: cast_nullable_to_non_nullable
              as dynamic,
      refundedAmount: freezed == refundedAmount
          ? _value.refundedAmount
          : refundedAmount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      chargePercentage: freezed == chargePercentage
          ? _value.chargePercentage
          : chargePercentage // ignore: cast_nullable_to_non_nullable
              as dynamic,
      chargeAmount: freezed == chargeAmount
          ? _value.chargeAmount
          : chargeAmount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      chargeGst: freezed == chargeGst
          ? _value.chargeGst
          : chargeGst // ignore: cast_nullable_to_non_nullable
              as dynamic,
      outwardBaseAmount: freezed == outwardBaseAmount
          ? _value.outwardBaseAmount
          : outwardBaseAmount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      outwardGst: freezed == outwardGst
          ? _value.outwardGst
          : outwardGst // ignore: cast_nullable_to_non_nullable
              as dynamic,
      outwardAmount: freezed == outwardAmount
          ? _value.outwardAmount
          : outwardAmount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      profitExcludingItc: freezed == profitExcludingItc
          ? _value.profitExcludingItc
          : profitExcludingItc // ignore: cast_nullable_to_non_nullable
              as dynamic,
      profitIncludingItc: freezed == profitIncludingItc
          ? _value.profitIncludingItc
          : profitIncludingItc // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentDetailModelImpl implements _PaymentDetailModel {
  const _$PaymentDetailModelImpl(
      {this.amount,
      this.discount,
      this.discountByAdmin,
      this.unitGstPercentage,
      this.unitGst,
      this.platformCharges,
      this.platformGstPercentage,
      this.platformChargesBase,
      this.platformChargesGst,
      this.walletDeduction,
      this.subTotal,
      this.refundedAmount,
      this.chargePercentage,
      this.chargeAmount,
      this.chargeGst,
      this.outwardBaseAmount,
      this.outwardGst,
      this.outwardAmount,
      this.profitExcludingItc,
      this.profitIncludingItc});

  factory _$PaymentDetailModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentDetailModelImplFromJson(json);

  @override
  final dynamic amount;
  @override
  final dynamic discount;
  @override
  final bool? discountByAdmin;
  @override
  final dynamic unitGstPercentage;
  @override
  final dynamic unitGst;
  @override
  final dynamic platformCharges;
  @override
  final dynamic platformGstPercentage;
  @override
  final dynamic platformChargesBase;
  @override
  final dynamic platformChargesGst;
  @override
  final dynamic walletDeduction;
  @override
  final dynamic subTotal;
  @override
  final dynamic refundedAmount;
  @override
  final dynamic chargePercentage;
  @override
  final dynamic chargeAmount;
  @override
  final dynamic chargeGst;
  @override
  final dynamic outwardBaseAmount;
  @override
  final dynamic outwardGst;
  @override
  final dynamic outwardAmount;
  @override
  final dynamic profitExcludingItc;
  @override
  final dynamic profitIncludingItc;

  @override
  String toString() {
    return 'PaymentDetailModel(amount: $amount, discount: $discount, discountByAdmin: $discountByAdmin, unitGstPercentage: $unitGstPercentage, unitGst: $unitGst, platformCharges: $platformCharges, platformGstPercentage: $platformGstPercentage, platformChargesBase: $platformChargesBase, platformChargesGst: $platformChargesGst, walletDeduction: $walletDeduction, subTotal: $subTotal, refundedAmount: $refundedAmount, chargePercentage: $chargePercentage, chargeAmount: $chargeAmount, chargeGst: $chargeGst, outwardBaseAmount: $outwardBaseAmount, outwardGst: $outwardGst, outwardAmount: $outwardAmount, profitExcludingItc: $profitExcludingItc, profitIncludingItc: $profitIncludingItc)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentDetailModelImpl &&
            const DeepCollectionEquality().equals(other.amount, amount) &&
            const DeepCollectionEquality().equals(other.discount, discount) &&
            (identical(other.discountByAdmin, discountByAdmin) ||
                other.discountByAdmin == discountByAdmin) &&
            const DeepCollectionEquality()
                .equals(other.unitGstPercentage, unitGstPercentage) &&
            const DeepCollectionEquality().equals(other.unitGst, unitGst) &&
            const DeepCollectionEquality()
                .equals(other.platformCharges, platformCharges) &&
            const DeepCollectionEquality()
                .equals(other.platformGstPercentage, platformGstPercentage) &&
            const DeepCollectionEquality()
                .equals(other.platformChargesBase, platformChargesBase) &&
            const DeepCollectionEquality()
                .equals(other.platformChargesGst, platformChargesGst) &&
            const DeepCollectionEquality()
                .equals(other.walletDeduction, walletDeduction) &&
            const DeepCollectionEquality().equals(other.subTotal, subTotal) &&
            const DeepCollectionEquality()
                .equals(other.refundedAmount, refundedAmount) &&
            const DeepCollectionEquality()
                .equals(other.chargePercentage, chargePercentage) &&
            const DeepCollectionEquality()
                .equals(other.chargeAmount, chargeAmount) &&
            const DeepCollectionEquality().equals(other.chargeGst, chargeGst) &&
            const DeepCollectionEquality()
                .equals(other.outwardBaseAmount, outwardBaseAmount) &&
            const DeepCollectionEquality()
                .equals(other.outwardGst, outwardGst) &&
            const DeepCollectionEquality()
                .equals(other.outwardAmount, outwardAmount) &&
            const DeepCollectionEquality()
                .equals(other.profitExcludingItc, profitExcludingItc) &&
            const DeepCollectionEquality()
                .equals(other.profitIncludingItc, profitIncludingItc));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        const DeepCollectionEquality().hash(amount),
        const DeepCollectionEquality().hash(discount),
        discountByAdmin,
        const DeepCollectionEquality().hash(unitGstPercentage),
        const DeepCollectionEquality().hash(unitGst),
        const DeepCollectionEquality().hash(platformCharges),
        const DeepCollectionEquality().hash(platformGstPercentage),
        const DeepCollectionEquality().hash(platformChargesBase),
        const DeepCollectionEquality().hash(platformChargesGst),
        const DeepCollectionEquality().hash(walletDeduction),
        const DeepCollectionEquality().hash(subTotal),
        const DeepCollectionEquality().hash(refundedAmount),
        const DeepCollectionEquality().hash(chargePercentage),
        const DeepCollectionEquality().hash(chargeAmount),
        const DeepCollectionEquality().hash(chargeGst),
        const DeepCollectionEquality().hash(outwardBaseAmount),
        const DeepCollectionEquality().hash(outwardGst),
        const DeepCollectionEquality().hash(outwardAmount),
        const DeepCollectionEquality().hash(profitExcludingItc),
        const DeepCollectionEquality().hash(profitIncludingItc)
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentDetailModelImplCopyWith<_$PaymentDetailModelImpl> get copyWith =>
      __$$PaymentDetailModelImplCopyWithImpl<_$PaymentDetailModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentDetailModelImplToJson(
      this,
    );
  }
}

abstract class _PaymentDetailModel implements PaymentDetailModel {
  const factory _PaymentDetailModel(
      {final dynamic amount,
      final dynamic discount,
      final bool? discountByAdmin,
      final dynamic unitGstPercentage,
      final dynamic unitGst,
      final dynamic platformCharges,
      final dynamic platformGstPercentage,
      final dynamic platformChargesBase,
      final dynamic platformChargesGst,
      final dynamic walletDeduction,
      final dynamic subTotal,
      final dynamic refundedAmount,
      final dynamic chargePercentage,
      final dynamic chargeAmount,
      final dynamic chargeGst,
      final dynamic outwardBaseAmount,
      final dynamic outwardGst,
      final dynamic outwardAmount,
      final dynamic profitExcludingItc,
      final dynamic profitIncludingItc}) = _$PaymentDetailModelImpl;

  factory _PaymentDetailModel.fromJson(Map<String, dynamic> json) =
      _$PaymentDetailModelImpl.fromJson;

  @override
  dynamic get amount;
  @override
  dynamic get discount;
  @override
  bool? get discountByAdmin;
  @override
  dynamic get unitGstPercentage;
  @override
  dynamic get unitGst;
  @override
  dynamic get platformCharges;
  @override
  dynamic get platformGstPercentage;
  @override
  dynamic get platformChargesBase;
  @override
  dynamic get platformChargesGst;
  @override
  dynamic get walletDeduction;
  @override
  dynamic get subTotal;
  @override
  dynamic get refundedAmount;
  @override
  dynamic get chargePercentage;
  @override
  dynamic get chargeAmount;
  @override
  dynamic get chargeGst;
  @override
  dynamic get outwardBaseAmount;
  @override
  dynamic get outwardGst;
  @override
  dynamic get outwardAmount;
  @override
  dynamic get profitExcludingItc;
  @override
  dynamic get profitIncludingItc;
  @override
  @JsonKey(ignore: true)
  _$$PaymentDetailModelImplCopyWith<_$PaymentDetailModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AmountDetailsModel _$AmountDetailsModelFromJson(Map<String, dynamic> json) {
  return _AmountDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$AmountDetailsModel {
  String? get message => throw _privateConstructorUsedError;
  String? get amount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AmountDetailsModelCopyWith<AmountDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AmountDetailsModelCopyWith<$Res> {
  factory $AmountDetailsModelCopyWith(
          AmountDetailsModel value, $Res Function(AmountDetailsModel) then) =
      _$AmountDetailsModelCopyWithImpl<$Res, AmountDetailsModel>;
  @useResult
  $Res call({String? message, String? amount});
}

/// @nodoc
class _$AmountDetailsModelCopyWithImpl<$Res, $Val extends AmountDetailsModel>
    implements $AmountDetailsModelCopyWith<$Res> {
  _$AmountDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? amount = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AmountDetailsModelImplCopyWith<$Res>
    implements $AmountDetailsModelCopyWith<$Res> {
  factory _$$AmountDetailsModelImplCopyWith(_$AmountDetailsModelImpl value,
          $Res Function(_$AmountDetailsModelImpl) then) =
      __$$AmountDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message, String? amount});
}

/// @nodoc
class __$$AmountDetailsModelImplCopyWithImpl<$Res>
    extends _$AmountDetailsModelCopyWithImpl<$Res, _$AmountDetailsModelImpl>
    implements _$$AmountDetailsModelImplCopyWith<$Res> {
  __$$AmountDetailsModelImplCopyWithImpl(_$AmountDetailsModelImpl _value,
      $Res Function(_$AmountDetailsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? amount = freezed,
  }) {
    return _then(_$AmountDetailsModelImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AmountDetailsModelImpl implements _AmountDetailsModel {
  const _$AmountDetailsModelImpl({this.message, this.amount});

  factory _$AmountDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AmountDetailsModelImplFromJson(json);

  @override
  final String? message;
  @override
  final String? amount;

  @override
  String toString() {
    return 'AmountDetailsModel(message: $message, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AmountDetailsModelImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message, amount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AmountDetailsModelImplCopyWith<_$AmountDetailsModelImpl> get copyWith =>
      __$$AmountDetailsModelImplCopyWithImpl<_$AmountDetailsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AmountDetailsModelImplToJson(
      this,
    );
  }
}

abstract class _AmountDetailsModel implements AmountDetailsModel {
  const factory _AmountDetailsModel(
      {final String? message, final String? amount}) = _$AmountDetailsModelImpl;

  factory _AmountDetailsModel.fromJson(Map<String, dynamic> json) =
      _$AmountDetailsModelImpl.fromJson;

  @override
  String? get message;
  @override
  String? get amount;
  @override
  @JsonKey(ignore: true)
  _$$AmountDetailsModelImplCopyWith<_$AmountDetailsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
