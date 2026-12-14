// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FetchWithdrawalDetailsResponseModelImpl
    _$$FetchWithdrawalDetailsResponseModelImplFromJson(
            Map<String, dynamic> json) =>
        _$FetchWithdrawalDetailsResponseModelImpl(
          status: json['status'] as int?,
          message: json['message'] as String?,
          data: json['data'] == null
              ? null
              : WithdrawalDetailsModel.fromJson(
                  json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$FetchWithdrawalDetailsResponseModelImplToJson(
        _$FetchWithdrawalDetailsResponseModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

_$WithdrawalDetailsModelImpl _$$WithdrawalDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WithdrawalDetailsModelImpl(
      amount: (json['amount'] as num?)?.toDouble(),
      isDocumentApproved: json['isDocumentApproved'] as bool?,
      payUAuthetication: json['payUAuthetication'] as bool?,
      chargesList: (json['chargesList'] as List<dynamic>?)
          ?.map((e) => ChargesListModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$WithdrawalDetailsModelImplToJson(
        _$WithdrawalDetailsModelImpl instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'isDocumentApproved': instance.isDocumentApproved,
      'payUAuthetication': instance.payUAuthetication,
      'chargesList': instance.chargesList,
    };

_$ChargesListModelImpl _$$ChargesListModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ChargesListModelImpl(
      name: json['name'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      extraData: json['extraData'] as String?,
    );

Map<String, dynamic> _$$ChargesListModelImplToJson(
        _$ChargesListModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'amount': instance.amount,
      'extraData': instance.extraData,
    };

_$AddBalanceResponseModelImpl _$$AddBalanceResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AddBalanceResponseModelImpl(
      status: json['status'] as int?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : AddBalanceDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AddBalanceResponseModelImplToJson(
        _$AddBalanceResponseModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

_$AccountDetailsModelImpl _$$AccountDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AccountDetailsModelImpl(
      accountNumber: json['accountNumber'] as int?,
      bankName: json['bankName'] as String?,
      ifscCode: json['ifscCode'] as String?,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$$AccountDetailsModelImplToJson(
        _$AccountDetailsModelImpl instance) =>
    <String, dynamic>{
      'accountNumber': instance.accountNumber,
      'bankName': instance.bankName,
      'ifscCode': instance.ifscCode,
      'name': instance.name,
    };

_$AddBalanceRequestModelImpl _$$AddBalanceRequestModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AddBalanceRequestModelImpl(
      amount: (json['amount'] as num).toDouble(),
    );

Map<String, dynamic> _$$AddBalanceRequestModelImplToJson(
        _$AddBalanceRequestModelImpl instance) =>
    <String, dynamic>{
      'amount': instance.amount,
    };

_$AddBalanceDataModelImpl _$$AddBalanceDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AddBalanceDataModelImpl(
      transactionId: json['transactionId'] as String?,
    );

Map<String, dynamic> _$$AddBalanceDataModelImplToJson(
        _$AddBalanceDataModelImpl instance) =>
    <String, dynamic>{
      'transactionId': instance.transactionId,
    };

_$PayUAddCustomerResponseModelImpl _$$PayUAddCustomerResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PayUAddCustomerResponseModelImpl(
      status: json['status'] as int?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : PayUAddCustomerDataModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PayUAddCustomerResponseModelImplToJson(
        _$PayUAddCustomerResponseModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

_$PayUAddCustomerDataModelImpl _$$PayUAddCustomerDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PayUAddCustomerDataModelImpl(
      state: json['state'] as String?,
    );

Map<String, dynamic> _$$PayUAddCustomerDataModelImplToJson(
        _$PayUAddCustomerDataModelImpl instance) =>
    <String, dynamic>{
      'state': instance.state,
    };

_$FetchAccountsResponseModelImpl _$$FetchAccountsResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$FetchAccountsResponseModelImpl(
      status: json['status'] as int?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => UpiData.fromJson(e as Map<String, dynamic>))
          .toList(),
      options: json['options'] == null
          ? null
          : OptionsData.fromJson(json['options'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$FetchAccountsResponseModelImplToJson(
        _$FetchAccountsResponseModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
      'options': instance.options,
    };

_$OptionsDataImpl _$$OptionsDataImplFromJson(Map<String, dynamic> json) =>
    _$OptionsDataImpl(
      upiWithdrawals: json['upiWithdrawals'] as bool?,
      bankWithdrawals: json['bankWithdrawals'] as bool?,
    );

Map<String, dynamic> _$$OptionsDataImplToJson(_$OptionsDataImpl instance) =>
    <String, dynamic>{
      'upiWithdrawals': instance.upiWithdrawals,
      'bankWithdrawals': instance.bankWithdrawals,
    };

_$UpiDataImpl _$$UpiDataImplFromJson(Map<String, dynamic> json) =>
    _$UpiDataImpl(
      id: json['id'] as String?,
      accountType: json['accountType'] as String?,
      accountNumber: json['accountNumber'] as String?,
      bankName: json['bankName'] as String?,
      ifscCode: json['ifscCode'] as String?,
      name: json['name'] as String?,
      fullName: json['fullName'] as String?,
      primaryAccount: json['primaryAccount'] as bool?,
    );

Map<String, dynamic> _$$UpiDataImplToJson(_$UpiDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'accountType': instance.accountType,
      'accountNumber': instance.accountNumber,
      'bankName': instance.bankName,
      'ifscCode': instance.ifscCode,
      'name': instance.name,
      'fullName': instance.fullName,
      'primaryAccount': instance.primaryAccount,
    };

_$FetchTransactionsResponseModelImpl
    _$$FetchTransactionsResponseModelImplFromJson(Map<String, dynamic> json) =>
        _$FetchTransactionsResponseModelImpl(
          status: json['status'] as int?,
          message: json['message'] as String?,
          data: (json['data'] as List<dynamic>?)
              ?.map((e) =>
                  TransactionDataModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$FetchTransactionsResponseModelImplToJson(
        _$FetchTransactionsResponseModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

_$TransactionDataModelImpl _$$TransactionDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TransactionDataModelImpl(
      id: json['_id'] as String?,
      userTitle: json['userTitle'] as String?,
      hostTitle: json['hostTitle'] as String?,
      transactionType: json['transactionType'] as String?,
      paymentStatus: json['paymentStatus'] as String?,
      userId: json['userId'],
      hostId: json['hostId'],
      bookingId: json['bookingId'],
      withdrawTransactionId: json['withdrawTransactionId'],
      withdrawStatus: json['withdrawStatus'] as String?,
      failedReason: json['failedReason'] as String?,
      orderId: json['orderId'] as String?,
      paymentId: json['paymentId'] as String?,
      amount: json['amount'],
      logs: (json['logs'] as List<dynamic>?)
          ?.map((e) => AmountDetailsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      paymentDetails: json['paymentDetails'] == null
          ? null
          : PaymentDetailModel.fromJson(
              json['paymentDetails'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$TransactionDataModelImplToJson(
        _$TransactionDataModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'userTitle': instance.userTitle,
      'hostTitle': instance.hostTitle,
      'transactionType': instance.transactionType,
      'paymentStatus': instance.paymentStatus,
      'userId': instance.userId,
      'hostId': instance.hostId,
      'bookingId': instance.bookingId,
      'withdrawTransactionId': instance.withdrawTransactionId,
      'withdrawStatus': instance.withdrawStatus,
      'failedReason': instance.failedReason,
      'orderId': instance.orderId,
      'paymentId': instance.paymentId,
      'amount': instance.amount,
      'logs': instance.logs,
      'createdAt': instance.createdAt?.toIso8601String(),
      'paymentDetails': instance.paymentDetails,
    };

_$PaymentDetailModelImpl _$$PaymentDetailModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentDetailModelImpl(
      amount: json['amount'],
      discount: json['discount'],
      discountByAdmin: json['discountByAdmin'] as bool?,
      unitGstPercentage: json['unitGstPercentage'],
      unitGst: json['unitGst'],
      platformCharges: json['platformCharges'],
      platformGstPercentage: json['platformGstPercentage'],
      platformChargesBase: json['platformChargesBase'],
      platformChargesGst: json['platformChargesGst'],
      walletDeduction: json['walletDeduction'],
      subTotal: json['subTotal'],
      refundedAmount: json['refundedAmount'],
      chargePercentage: json['chargePercentage'],
      chargeAmount: json['chargeAmount'],
      chargeGst: json['chargeGst'],
      outwardBaseAmount: json['outwardBaseAmount'],
      outwardGst: json['outwardGst'],
      outwardAmount: json['outwardAmount'],
      profitExcludingItc: json['profitExcludingItc'],
      profitIncludingItc: json['profitIncludingItc'],
    );

Map<String, dynamic> _$$PaymentDetailModelImplToJson(
        _$PaymentDetailModelImpl instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'discount': instance.discount,
      'discountByAdmin': instance.discountByAdmin,
      'unitGstPercentage': instance.unitGstPercentage,
      'unitGst': instance.unitGst,
      'platformCharges': instance.platformCharges,
      'platformGstPercentage': instance.platformGstPercentage,
      'platformChargesBase': instance.platformChargesBase,
      'platformChargesGst': instance.platformChargesGst,
      'walletDeduction': instance.walletDeduction,
      'subTotal': instance.subTotal,
      'refundedAmount': instance.refundedAmount,
      'chargePercentage': instance.chargePercentage,
      'chargeAmount': instance.chargeAmount,
      'chargeGst': instance.chargeGst,
      'outwardBaseAmount': instance.outwardBaseAmount,
      'outwardGst': instance.outwardGst,
      'outwardAmount': instance.outwardAmount,
      'profitExcludingItc': instance.profitExcludingItc,
      'profitIncludingItc': instance.profitIncludingItc,
    };

_$AmountDetailsModelImpl _$$AmountDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AmountDetailsModelImpl(
      message: json['message'] as String?,
      amount: json['amount'] as String?,
    );

Map<String, dynamic> _$$AmountDetailsModelImplToJson(
        _$AmountDetailsModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'amount': instance.amount,
    };
