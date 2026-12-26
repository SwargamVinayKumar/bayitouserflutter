import 'package:bayitouser/components/custom_action_button.dart';
import 'package:bayitouser/components/custom_network_image.dart';
import 'package:bayitouser/components/image_carousel_component.dart';
import 'package:bayitouser/components/primary_button.dart';
import 'package:bayitouser/utils/app_styles.dart';
import 'package:bayitouser/utils/custom_color.dart';
import 'package:bayitouser/view_models/booking_view_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/responseModels/booking_response_model.dart';
import '../models/responseModels/outlet_response_model.dart';
import '../models/responseModels/table_response_model.dart';
import '../pages/rating_reviews_page.dart';
import 'package:get/get.dart';

import '../utils/progress_dialog.dart';
import 'custom_gradient_button.dart';
import 'outlet_detail_card.dart';

class TableItemWidgetPrime extends StatelessWidget {
  final TableModel? table;
  final RatingAndReviewModel? ratingAndReviewModel;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onViewRating;
  final bool? giveRatingBtn;
  final bool? showRating;

  const TableItemWidgetPrime({
    super.key,
    required this.table,
    this.ratingAndReviewModel,
    required this.isSelected,
    required this.onTap,
    required this.onViewRating,
    this.showRating = true,
    this.giveRatingBtn = false,
  });

  static const List<Map<String, dynamic>> _categories = [
    {"title": "Corner Table", "value": "Corner", "icon": Icons.table_bar_outlined},
    {"title": "Middle Table", "value": "Middle", "icon": Icons.deck_outlined},
    {"title": "Ventilation Table", "value": "Ventilation", "icon": Icons.window_sharp},
    {"title": "Stress Free", "value": "Stress Free", "icon": Icons.coffee_outlined},
    {"title": "Luxury table", "value": "Luxury", "icon": Icons.star_border_purple500_outlined},
    {"title": "Family", "value": "Family", "icon": Icons.family_restroom},
    {"title": "Photography Table", "value": "Photography", "icon": Icons.camera},
    {"title": "Work Table", "value": "Work", "icon": Icons.laptop},
    {"title": "Business Table", "value": "Business", "icon": Icons.handshake},
    {"title": "Study Table", "value": "Study", "icon": Icons.book},
    {"title": "Sofa Type Table", "value": "Sofa Type", "icon": Icons.chair},
    {"title": "Date & Couple Table", "value": "Date & Couple", "icon": Icons.deck_outlined},
    {"title": "SocialMedia Table", "value": "SocialMedia", "icon": Icons.deck_outlined},

    {"title": "Kids Table", "value": "Kids", "icon": Icons.deck_outlined},
    {"title": "Global Guest Table", "value": "Global Guest", "icon": Icons.deck_outlined},
    {"title": "Celebrity Table", "value": "Celebrity", "icon": Icons.deck_outlined},
  ];

  IconData _iconForSeatTypeIcon(String? seatType) {
    final needle = (seatType ?? '').trim().toLowerCase();
    return _categories.firstWhere(
          (c) => c['value'].toString().trim().toLowerCase() == needle,
      orElse: () => _categories.first,
    )['icon'] as IconData;
  }

  String _iconForSeatTypeAsset(String? seatType) {
    final needle = (seatType ?? '').trim().toLowerCase();
    return "assets/images/${_categories.firstWhere(
          (c) => c['value'].toString().trim().toLowerCase() == needle,
      orElse: () => _categories.first,
    )['value']}.jpeg";
  }

  @override
  Widget build(BuildContext context) {
    final hasImages = table?.images?.isNotEmpty == true;
    final hasReview =
        ratingAndReviewModel?.review?.isNotEmpty == true;

    // Common text colors
    final primaryText =
    !isSelected ? CustomColors.secondary : Colors.white;
    final subText = !isSelected
        ? CustomColors.secondary.withOpacity(0.7)
        : Colors.white70;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: !isSelected ? CustomColors.white : CustomColors.secondary,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: !isSelected ? Colors.white24 : CustomColors.secondary,
            width: 2,
          ),
          boxShadow: !isSelected
              ? const []
              : [
            BoxShadow(
              color: CustomColors.secondary.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // ---------- IMAGE / PLACEHOLDER ----------
            if (hasImages)
              Stack(
                alignment: Alignment.topLeft,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: ImageCarouselComponent(
                      imageUrls: table?.images ?? [],
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      children: [
                        if(table?.vip == true)  Image.asset("assets/images/VIP.png",width: 100,height: 50,),
                        if(table?.party99 == true)  Image.asset("assets/images/part99_tag.png",width: 100,height: 50,),
                      ],
                    ),
                  )
                ],
              )
            else
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Column(
                  children: [
                    Icon(
                      Icons.table_restaurant_rounded,
                      color: !isSelected
                          ? CustomColors.secondary
                          : Colors.white,
                      size: 40,
                    ),
                    if (showRating == true)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star_rounded,
                                color: Colors.orange, size: 18),
                            const SizedBox(width: 4),
                            Text(
                              "${table?.rating ?? 0}",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: primaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),

            // ---------- REVIEW CHIP (FIXED + RESPONSIVE) ----------
            if (hasReview)
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: InkWell(
                  onTap: onViewRating,
                  borderRadius: BorderRadius.circular(15),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 6),
                    decoration: BoxDecoration(
                      color: CustomColors.secondary,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: !isSelected
                            ? CustomColors.primary
                            : CustomColors.secondary,
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [

                      ClipRRect(
                      borderRadius: BorderRadius.circular(200),
                      child:Image.asset(_iconForSeatTypeAsset(table?.seatType),width: 40,height: 40)
                      ),
                        // -------- Category icon circle --------
                        // Container(
                        //   width: 40,
                        //   height: 40,
                        //   decoration: BoxDecoration(
                        //     color: !isSelected
                        //         ? CustomColors.secondary
                        //         : Colors.green,
                        //     shape: BoxShape.circle,
                        //     border: Border.all(
                        //       color: !isSelected
                        //           ? CustomColors.secondary
                        //           : CustomColors.primary,
                        //       width: 1.5,
                        //     ),
                        //   ),
                        //   child:
                        //
                        //   Icon(
                        //     _iconForSeatTypeIcon(table?.seatType),
                        //     color: Colors.white,
                        //     size: 20,
                        //   ),
                        // ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Container(width:1,height: 15,color: CustomColors.primary),
                        ),

                        // -------- Seat type (flexible) --------
                        Flexible(
                          child: Text(
                            "${table?.seatType}".capitalizeFirst ?? "",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),

                        const SizedBox(width: 4),

                        // -------- "Table" label --------
                        const Text(
                          "Table",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: Colors.green,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Container(width:1,height: 15,color: CustomColors.primary),
                        ),

                        // -------- Review chip (flexible) --------
                        Flexible(
                          flex: 2,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Colors.green
                                  : CustomColors.primary,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: CustomColors.primary,
                                width: 1.5,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: Text(
                                    "${ratingAndReviewModel?.review}",
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.green,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 5),
                                const Icon(
                                  Icons.favorite,
                                  color: CustomColors.red,
                                  size: 12,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // ---------- BOTTOM INFO ----------
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${table?.tableNumber}".capitalizeFirst ?? "",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: primaryText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${table?.seatCapacity} Seater",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: subText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  InkWell(
                    onTap: onViewRating,
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/images/star.png",
                            width: 12,
                            height: 12,
                            color: Colors.orange,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "${table?.rating ?? 0}",
                            style: TextStyle(
                              color: subText,
                              fontWeight: FontWeight.w800,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if(giveRatingBtn == true) Padding(
              padding: const EdgeInsets.all(20),
              child: CustomGradientButton(onTap: onViewRating, title: 'Give Rating',btnColor: CustomColors.white,textColor:CustomColors.secondary),
            ),
          ],
        ),
      ),
    );
  }
}

class TableItemWidget extends StatelessWidget {
  final TableModel table;
  final bool isSelected;
  final VoidCallback onTap;

  const TableItemWidget({
    super.key,
    required this.table,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? CustomColors.secondary : CustomColors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? CustomColors.secondary : Colors.white24,
            width: 2,
          ),
          boxShadow: isSelected ? [
            BoxShadow(
              color: CustomColors.secondary.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ] : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (table.images != null && table.images!.isNotEmpty)
               Stack(
                 alignment: Alignment.topLeft,
                 children: [
                   ClipRRect(
                     borderRadius: BorderRadius.circular(12),
                     child: ImageCarouselComponent(
                       imageUrls: table.images ?? [],
                       height: 60,
                       width: 60,
                       fit: BoxFit.cover,
                     ),
                   ),
                   Padding(
                     padding: const EdgeInsets.all(8),
                     child:
                       Row(
                         children: [
                           if(table.vip == true)  Image.asset("assets/images/VIP.png",width: 30,height: 10,),
                           if(table.party99 == true)  Image.asset("assets/images/part99_tag.png",width: 30,height: 10,),
                         ],
                       )
                   )
                 ],
               )
            else
              Icon(
                Icons.table_restaurant_rounded,
                color: isSelected ? Colors.white : CustomColors.secondary,
                size: 40,
              ),
            const SizedBox(height: 8),
            Text(
              "${table.tableNumber}",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : CustomColors.secondary,
              ),
            ),
            Text(
              "${table.seatCapacity} Seater",
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? Colors.white70 : CustomColors.secondary.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SeatItemWidget extends StatelessWidget {
  final SeatModel? seat;
  final bool isSelected;
  final bool isBooked;
  final VoidCallback onTap;

  const SeatItemWidget({
    super.key,
    required this.seat,
    required this.isSelected,
    required this.isBooked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    print(seat);
    print(isSelected);
    print(isBooked);
    Color getBgColor() {
      if (isBooked) return Colors.grey.withOpacity(0.2);
      if (isSelected) return CustomColors.secondary;
      return CustomColors.white.withOpacity(0.1);
    }

    Color getContentColor() {
      if (isBooked) return Colors.grey;
      if (isSelected) return Colors.white;
      return CustomColors.secondary;
    }

    return GestureDetector(
      onTap: isBooked ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: getBgColor(),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? CustomColors.secondary : (isBooked ? Colors.transparent : Colors.white24),
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // if (seat.images != null && seat.images!.isNotEmpty)
            //   ClipRRect(
            //     borderRadius: BorderRadius.circular(12),
            //     child: ImageCarouselComponent(
            //       imageUrls: seat.images ?? [],
            //       height: 60,
            //       width: 60,
            //       fit: BoxFit.cover,
            //     ),
            //   ),
            Icon(
              Icons.chair_rounded,
              color: getContentColor(),
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              seat?.seatNumber ?? "" + "(${seat?.seatType ?? ""})",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: getContentColor(),
              ),
            ),
            if (seat?.charges?.perHour != null)
              Text(
                "₹${seat?.charges!.perHour}/hr",
                style: TextStyle(
                  fontSize: 10,
                  color: getContentColor().withOpacity(0.8),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

Widget buildSectionHeader(String title, IconData icon) {
  return Row(
    children: [
      Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              CustomColors.secondary.withOpacity(0.2),
              CustomColors.secondary.withOpacity(0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: CustomColors.secondary,
          size: 18,
        ),
      ),
      const SizedBox(width: 10),
      Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: CustomColors.secondary,
        ),
      ),
    ],
  );
}


Widget buildPriceSummary(BookingAvailabilityData? details) {
  return Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          CustomColors.secondary.withOpacity(0.05),
          CustomColors.secondary.withOpacity(0.02),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: CustomColors.secondary.withOpacity(0.1),
        width: 1.5,
      ),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: CustomColors.secondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.receipt_long_rounded,
                color: CustomColors.secondary,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              "Booking Summary",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: CustomColors.secondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        buildPriceRow(
          details?.table?.party99 == true ? "Party package charges" : "Base Charge",
          "₹${details?.bookingDetails?.perHourCharge}/hr",
          Icons.currency_rupee_rounded,
        ),
        const SizedBox(height: 10),
        if(details?.bookingDetails?.professionalCharge >0) buildPriceRow(
          "Professional Charges",
          "₹${details?.bookingDetails?.professionalCharge}/hr",
          Icons.currency_rupee_rounded,
        ),
        const SizedBox(height: 10),
        buildPriceRow(
          "Duration",
          "${details?.bookingDetails?.duration} Hours",
          Icons.timer_rounded,
        ),
        const Divider(height: 24, color: CustomColors.secondary),
        buildPriceRow(
          "Total Amount",
          "₹${details?.bookingDetails?.totalAmount}",
          Icons.payments_rounded,
          isTotal: true,
        ),
      ],
    ),
  );
}


Widget buildUserDetails(BookingModel? booking){
  return Container(
    margin: EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CustomColors.secondary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child:Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: CustomNetworkImage(
              imageUrl: booking?.userId?.profilePic ?? "",
              width: 95,
              height: 120,
              fit: BoxFit.cover,
              borderRadius: 18,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  booking?.userId?.name ?? "",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: CustomColors.textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  (booking?.userId?.designations?.map((designation) => designation.name ?? "") ?? []).join(","),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: CustomColors.textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  booking?.userId?.dob ?? "",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: CustomColors.textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  booking?.userId?.gender ?? "",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: CustomColors.textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Charges : ${booking?.userId?.charges?.perHour ?? ""}/hr",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: CustomColors.textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Mobile : ${booking?.userId?.mobile ?? ""}",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: CustomColors.textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Email : ${booking?.userId?.email ?? ""}",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: CustomColors.textColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
        ],
      ) );
}

Widget buildPriceRow(String label, String value, IconData icon, {bool isTotal = false}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        children: [
          Icon(
            icon,
            color: isTotal ? CustomColors.secondary : Colors.grey.shade600,
            size: isTotal ? 18 : 16,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
              color: isTotal ? CustomColors.secondary : Colors.grey.shade700,
            ),
          ),
        ],
      ),
      Text(
        value,
        style: TextStyle(
          fontSize: isTotal ? 20 : 15,
          fontWeight: isTotal ? FontWeight.w800 : FontWeight.w600,
          color: isTotal ? CustomColors.secondary : Colors.grey.shade800,
        ),
      ),
    ],
  );
}

Widget buildOutletHeader(dynamic booking) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: CustomColors.secondary.withOpacity(0.05),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: CustomNetworkImage(
            imageUrl: booking.outletId?.businessLogo ?? "",
            width: 80,
            height: 80,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      booking.outletId?.businessName ?? "",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: CustomColors.secondary),
                    ),
                  ),
                  if(booking.outletId?.verified == true) Image.asset("assets/images/verified.png",width: 20,height: 20,)
                ],
              ),
              const SizedBox(height: 4),
              Text(
                booking.outletId?.location?.address1 ?? "",
                style: TextStyle(fontSize: 14, color: CustomColors.secondary.withOpacity(0.7)),
              ),
            ],
          ),
        )
      ],
    ),
  );
}

Widget buildOutletInfo(OutletModel? outletModel) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              CustomColors.secondary,
              CustomColors.secondary.withOpacity(0.8),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: CustomColors.secondary.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: CustomNetworkImage(
                  imageUrl: outletModel?.businessLogo ?? "",
                  width: 75,
                  height: 75,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    outletModel?.businessName ?? "Outlet Name",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: -0.3,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: Colors.white.withOpacity(0.8),
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          outletModel?.location?.address1 ?? "Location not available",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.star_rounded,
                          color: Colors.amber.shade300,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          outletModel?.rating.toString() ?? "0",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "(${outletModel?.ratingCount ?? 0})",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 20),
      const Text(
        "Amenities",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: CustomColors.darkBlack,
        ),
      ),
      const SizedBox(height: 14),
      Wrap(
        spacing: 10,
        runSpacing: 10,
        children: outletModel?.amenities?.map((ameniny) => OutletDetailCard(
          title: ameniny.name ?? "",
          isChip: true,
        )).toList() ?? [],
      ),
      const SizedBox(height: 20),
    ],
  );
}

Widget buildSectionTitle(String title) {
  return Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: CustomColors.secondary));
}

Widget buildStatusChip(String status) {
  Color color = Colors.orange;
  if (status == "confirmed" || status == "completed") color = Colors.green;
  if (status == "cancelled") color = Colors.red;

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    decoration: BoxDecoration(
      color: color.withOpacity(0.1),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color),
    ),
    child: Text(
      status.toUpperCase().replaceAll("_", " "),
      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color),
    ),
  );
}

Widget buildInfoCard(List<Widget> children) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
    ),
    child: Column(children: children),
  );
}

Widget infoRow(IconData icon, String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      children: [
        Icon(icon, size: 20, color: CustomColors.secondary.withOpacity(0.7)),
        const SizedBox(width: 12),
        Text(label, style: TextStyle(fontSize: 14, color: CustomColors.secondary.withOpacity(0.7))),
        const Spacer(),
        Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: CustomColors.secondary)),
      ],
    ),
  );
}
