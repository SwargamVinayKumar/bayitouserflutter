// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BookingRequestModelImpl _$$BookingRequestModelImplFromJson(
        Map<String, dynamic> json) =>
    _$BookingRequestModelImpl(
      excludingBookingId: json['excludingBookingId'] as String?,
      bookingId: json['bookingId'] as String?,
      outletId: json['outletId'] as String?,
      tableId: json['tableId'] as String?,
      seatIds:
          (json['seatIds'] as List<dynamic>?)?.map((e) => e as String).toList(),
      checkIn: json['checkIn'] as String?,
      checkOut: json['checkOut'] as String?,
      paymentType: json['paymentType'] as String?,
      bookingType: json['bookingType'] as String?,
      readyToMeet: json['readyToMeet'] as bool?,
      guestDetailsList: (json['guestDetailsList'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList(),
      couponId: json['couponId'] as String?,
      paymentDetails: json['paymentDetails'] as Map<String, dynamic>?,
      orderId: json['orderId'] as String?,
      paymentId: json['paymentId'] as String?,
    );

Map<String, dynamic> _$$BookingRequestModelImplToJson(
        _$BookingRequestModelImpl instance) =>
    <String, dynamic>{
      'excludingBookingId': instance.excludingBookingId,
      'bookingId': instance.bookingId,
      'outletId': instance.outletId,
      'tableId': instance.tableId,
      'seatIds': instance.seatIds,
      'checkIn': instance.checkIn,
      'checkOut': instance.checkOut,
      'paymentType': instance.paymentType,
      'bookingType': instance.bookingType,
      'readyToMeet': instance.readyToMeet,
      'guestDetailsList': instance.guestDetailsList,
      'couponId': instance.couponId,
      'paymentDetails': instance.paymentDetails,
      'orderId': instance.orderId,
      'paymentId': instance.paymentId,
    };

_$RatingReviewRequestModelImpl _$$RatingReviewRequestModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RatingReviewRequestModelImpl(
      outletId: json['outletId'] as String?,
      tableId: json['tableId'] as String?,
      ratedFor: json['ratedFor'] as String?,
      review: json['review'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$RatingReviewRequestModelImplToJson(
        _$RatingReviewRequestModelImpl instance) =>
    <String, dynamic>{
      'outletId': instance.outletId,
      'tableId': instance.tableId,
      'ratedFor': instance.ratedFor,
      'review': instance.review,
      'rating': instance.rating,
    };
