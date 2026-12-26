import 'dart:async';

import 'package:bayitouser/api/api_result.dart';
import 'package:bayitouser/components/custom_action_button.dart';
import 'package:bayitouser/components/custom_gradient_button.dart';
import 'package:bayitouser/components/custom_lottie_loading.dart';
import 'package:bayitouser/components/empty_data_view.dart';
import 'package:bayitouser/components/helper_bottom_sheet.dart';
import 'package:bayitouser/components/table_seat_item.dart';
import 'package:bayitouser/models/responseModels/outlet_response_model.dart';
import 'package:bayitouser/pages/sign_in_page.dart';
import 'package:bayitouser/utils/progress_dialog.dart';
import 'package:bayitouser/utils/statefullwrapper.dart';
import 'package:bayitouser/view_models/booking_view_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../components/custom_network_image.dart';
import '../components/empty_data_view_with_button.dart';
import '../components/outlet_detail_card.dart';
import '../components/section_title_item.dart';
import '../models/responseModels/booking_response_model.dart';
import '../models/responseModels/table_response_model.dart';
import '../utils/custom_color.dart';
import 'package:get/get.dart';

import '../view_models/auth_view_model.dart';

class BookTablePage extends StatefulWidget {
  final OutletModel? outletModel;

  const BookTablePage({super.key, this.outletModel});

  @override
  State<BookTablePage> createState() => _BookTablePageState();
}

class _BookTablePageState extends State<BookTablePage>
    with SingleTickerProviderStateMixin {
  final authViewModel = Get.put(AuthViewModel());
  final bookingViewModel = Get.put(BookingViewModel());
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  // ✅ Store workers so they can be disposed
  final List<Worker> _workers = [];

  // ✅ Debounce timer for API calls
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    // ✅ Set initial time slot to current hour if today (deferred to post frame)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _checkAndUpdateTimeSlotForToday();
      }
    });

    // ✅ Setup listeners immediately (no addPostFrameCallback needed)
    _setupListeners();

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _animationController.forward();
    });
  }

  DaySlot? _getDaySlotForDate(DateTime date) {
    final dayName = DateFormat("EEEE").format(date).toLowerCase();
    final daySlots = widget.outletModel?.daySlots;
    if (daySlots == null) return null;
    try {
      return daySlots.firstWhere((slot) => slot.day?.toLowerCase() == dayName);
    } catch (_) {
      return null;
    }
  }

  List<String> _getAvailableTimeSlotsForDate(DateTime date) {
    final daySlot = _getDaySlotForDate(date);
    if (daySlot == null || daySlot.status == false) {
      return [];
    }

    int startHour = (daySlot.startTime ?? 0) ~/ 3600000;
    int endHour = (daySlot.endTime ?? 0) ~/ 3600000;
    if (endHour <= startHour) {
      endHour = 24;
    }

    List<String> slots = [];
    for (int hour = startHour; hour < endHour; hour++) {
      final dt = DateTime(2026, 1, 1, hour, 0);
      slots.add(DateFormat("hh:mm a").format(dt));
    }
    return slots;
  }

  void _checkAndUpdateTimeSlotForToday() {
    final now = DateTime.now();
    final selectedDate = bookingViewModel.selectedDate.value;
    bool isToday = selectedDate.year == now.year &&
        selectedDate.month == now.month &&
        selectedDate.day == now.day;

    final timeSlots = _getAvailableTimeSlotsForDate(selectedDate);
    bookingViewModel.sortedTimeSlots.value = timeSlots;
    if (timeSlots.isEmpty) {
      bookingViewModel.selectedTimeIndex.value = -1;
      return;
    }

    if (isToday) {
      int minAllowedHour = now.hour;
      if (now.minute > 0) {
        minAllowedHour = now.hour + 1;
      }

      int targetIndex = 0;
      for (int i = 0; i < timeSlots.length; i++) {
        final parsedDate = DateFormat("hh:mm a").parse(timeSlots[i]);
        if (parsedDate.hour >= minAllowedHour) {
          targetIndex = i;
          break;
        }
        targetIndex = i;
      }
      bookingViewModel.selectedTimeIndex.value = targetIndex > timeSlots.length - 1 ? timeSlots.length - 1 : targetIndex;
    } else {
      if (bookingViewModel.selectedTimeIndex.value >= timeSlots.length || bookingViewModel.selectedTimeIndex.value < 0) {
        bookingViewModel.selectedTimeIndex.value = 0;
      }
    }
  }

  Widget _buildOutletClosedView() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              "assets/images/cafe.jpg",
              width: 160,
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "Outlet Closed",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: CustomColors.secondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "This outlet is closed on the selected date.\nPlease choose another date.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Using ever() instead of listen() — fires reliably on Rx changes
  void _setupListeners() {
    _workers.addAll([
      ever(bookingViewModel.selectedDate, (_) {
        _checkAndUpdateTimeSlotForToday();
        _autoCheckAvailability();
      }),
      ever(bookingViewModel.selectedTimeIndex, (_) => _autoCheckAvailability()),
      ever(bookingViewModel.durationHours, (_) => _autoCheckAvailability()),
      ever(bookingViewModel.selectedTable, (_) => _autoCheckAvailability()),
      ever(bookingViewModel.selectedSeats, (_) => _autoCheckAvailability()),
    ]);
  }

  // ✅ Debounced auto-check
  void _autoCheckAvailability() {
    if (widget.outletModel?.id == null) return;
    if (bookingViewModel.selectedTable.value == null) return;
    if (bookingViewModel.selectedSeats.isEmpty) return;

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (!mounted) return;
      bookingViewModel.checkAvailability(widget.outletModel!.id!, null);
    });
  }

  @override
  void dispose() {
    // ✅ Dispose workers and debounce timer
    for (final worker in _workers) {
      worker.dispose();
    }
    _workers.clear();
    _debounce?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: bookingViewModel.selectedDate.value,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
      locale: const Locale('en', 'GB'),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: CustomColors.secondary,
              onPrimary: Colors.white,
              surface: Colors.white,
            ),
            dialogBackgroundColor: Colors.white,
          ),
          child: child!,
        );
      },
    );
    if (pickedDate != null) {
      bookingViewModel.selectedDate.value = pickedDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.white,
      appBar: _buildAppBar(),
      body: StatefulWrapper(
        onInit: () {
          bookingViewModel.checkAvailabilityObserver.value = ApiResult.init();
          bookingViewModel.checkAvailability(widget.outletModel!.id!, null);
        },
        child: SafeArea(
          child: Stack(
            children: [
              FadeTransition(
                opacity: _fadeAnimation,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Obx(() {
                      final selectedDate = bookingViewModel.selectedDate.value;
                      final timeSlots = _getAvailableTimeSlotsForDate(selectedDate);
                      bookingViewModel.sortedTimeSlots.value = timeSlots;
                      final isClosed = timeSlots.isEmpty;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 12),
                          buildOutletInfo(widget.outletModel),
                          const SizedBox(height: 28),
                          buildSectionHeader(
                              "Select Date", Icons.calendar_today_rounded),
                          const SizedBox(height: 12),
                          _buildDatePicker(),
                          const SizedBox(height: 28),
                          buildSectionHeader(
                              "Select Time Slot", Icons.access_time_rounded),
                          const SizedBox(height: 14),
                          _buildTimeSlotPicker(),
                          const SizedBox(height: 28),
                          if (isClosed) ...[
                            _buildOutletClosedView(),
                            const SizedBox(height: 40),
                          ] else ...[
                            buildSectionHeader("Duration", Icons.timer_rounded),
                            const SizedBox(height: 12),
                            _buildDurationPicker(),
                            const SizedBox(height: 28),
                            buildSectionHeader(
                                "Select Table", Icons.table_restaurant_rounded),
                            const SizedBox(height: 16),
                            _buildTableSelection(),
                            const SizedBox(height: 32),
                            _buildBookingActions(),
                            const SizedBox(height: 30),
                          ],
                        ],
                      );
                    }),
                  ),
                ),
              ),
              Obx(() => bookingViewModel
                  .checkAvailabilityObserver.value
                  .maybeWhen(
                loading: (cds) => const CustomLottieLoading(),
                orElse: () => const SizedBox(),
              )),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CustomActionButton(
          icon: Icons.arrow_back_ios_new_rounded,
          onTap: () => Get.back(),
        ),
      ),
      title: Text(
        "Book Table",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: CustomColors.secondary,
          letterSpacing: -0.5,
        ),
      ),
      actions: const [],
    );
  }

  Widget _buildDatePicker() {
    return GestureDetector(
      onTap: () => _selectDate(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              CustomColors.secondary.withOpacity(0.05),
              CustomColors.secondary.withOpacity(0.02),
            ],
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: CustomColors.secondary.withOpacity(0.15),
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                    Icons.calendar_month_rounded,
                    color: CustomColors.secondary,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Obx(() => Text(
                  DateFormat("EEE, d MMM yyyy")
                      .format(bookingViewModel.selectedDate.value),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: CustomColors.secondary,
                  ),
                )),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: CustomColors.secondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.arrow_drop_down_rounded,
                color: CustomColors.secondary,
                size: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeSlotPicker() {
    return Obx(() {
      final selectedDate = bookingViewModel.selectedDate.value;
      final timeSlots = _getAvailableTimeSlotsForDate(selectedDate);
      bookingViewModel.sortedTimeSlots.value = timeSlots;

      if (timeSlots.isEmpty) {
        return const SizedBox.shrink();
      }

      return SizedBox(
        height: 50,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          itemCount: timeSlots.length,
          itemBuilder: (context, index) {


            final now = DateTime.now();
            bool isToday = selectedDate.year == now.year &&
                selectedDate.month == now.month &&
                selectedDate.day == now.day;

            final parsedDate = DateFormat("hh:mm a").parse(timeSlots[index]);
            int slotHour = parsedDate.hour;
            int minAllowedHour = now.hour;
            if (now.minute > 0) {
              minAllowedHour = now.hour + 1;
            }
            bool isDisabled = isToday && slotHour < minAllowedHour;

            return isDisabled ? const SizedBox() : Obx((){
              bool isSelected =
                  bookingViewModel.selectedTimeIndex.value == index;

              return  Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: GestureDetector(
                  onTap: isDisabled
                      ? null
                      : () {
                    bookingViewModel.selectedTimeIndex.value = index;
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    decoration: BoxDecoration(
                      gradient: isSelected
                          ? LinearGradient(
                        colors: [
                          CustomColors.secondary,
                          CustomColors.secondary.withOpacity(0.8),
                        ],
                      )
                          : null,
                      color: isDisabled
                          ? Colors.grey.shade200
                          : (isSelected ? null : Colors.grey.shade50),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isDisabled
                            ? Colors.grey.shade300
                            : (isSelected
                            ? CustomColors.secondary
                            : Colors.grey.shade200),
                        width: isSelected ? 1.5 : 1,
                      ),
                      boxShadow: isSelected
                          ? [
                        BoxShadow(
                          color: CustomColors.secondary.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ]
                          : [],
                    ),
                    child: Center(
                      child: Text(
                        timeSlots[index],
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: isDisabled
                              ? Colors.grey.shade400
                              : (isSelected ? Colors.white : CustomColors.secondary),
                        ),
                      ),
                    ),
                  ),
                ),
              );},
            );
          },
        ),
      );
    });
  }

  Widget _buildDurationPicker() {
    return Obx(() {
      final selectedDate = bookingViewModel.selectedDate.value;
      final timeSlots = _getAvailableTimeSlotsForDate(selectedDate);
      bookingViewModel.sortedTimeSlots.value = timeSlots;
      int currentIndex = bookingViewModel.selectedTimeIndex.value;

      int maxHours = 5;
      if (currentIndex >= 0 && currentIndex < timeSlots.length) {
        maxHours = timeSlots.length - currentIndex;
      }
      int allowedMax = maxHours < 1 ? 1 : (maxHours > 5 ? 5 : maxHours);

      if (bookingViewModel.durationHours.value > allowedMax) {
        bookingViewModel.durationHours.value = allowedMax;
      }

      List<int> durations = List.generate(allowedMax, (i) => i + 1);

      return Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: durations.map((hours) {
            return Expanded(
              child: GestureDetector(
                onTap: () => bookingViewModel.durationHours.value = hours,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    gradient: bookingViewModel.durationHours.value == hours
                        ? LinearGradient(
                      colors: [
                        CustomColors.secondary,
                        CustomColors.secondary.withOpacity(0.8),
                      ],
                    )
                        : null,
                    color: bookingViewModel.durationHours.value == hours ? null : Colors.transparent,
                    borderRadius: BorderRadius.circular(13),
                    boxShadow: bookingViewModel.durationHours.value == hours
                        ? [
                      BoxShadow(
                        color: CustomColors.secondary.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                        : [],
                  ),
                  child: Text(
                    "$hours hr",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color:
                      bookingViewModel.durationHours.value == hours ? Colors.white : CustomColors.secondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      );
    });
  }

  Widget _buildTableSelection() {
    return Obx(() {
      return bookingViewModel.fetchTablesObserver.value.when(
        init: () => const SizedBox.shrink(),
        errorData: (e) => const SizedBox.shrink(),
        loadingData: (e) => const SizedBox.shrink(),
        loading: (msg) => Center(
          child: Column(
            children: [
              ProgressDialog(),
              const SizedBox(height: 8),
              Text(
                "Loading tables...",
                style: TextStyle(
                  color: CustomColors.secondary,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        success: (data) {
          if (data.data?.tables == null || data.data!.tables!.isEmpty) {
            return Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: const EmptyDataView(
                  text: "No tables available \nPlease try another time or date"),
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 160,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount: data.data!.tables!.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemBuilder: (context, index) {
                    final table = data.data!.tables![index];
                    return Obx(() => TableItemWidget(
                      table: table,
                      isSelected: bookingViewModel.selectedTable.value?.id == table.id,
                      onTap: () => bookingViewModel.selectTable(table),
                    ));
                  },
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                "Table Amenities",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: CustomColors.darkBlack,
                ),
              ),
              const SizedBox(height: 14),
              Obx(() => Wrap(
                spacing: 10,
                runSpacing: 10,
                children: bookingViewModel.selectedTable.value?.amenities?.map((ameniny) => OutletDetailCard(
                  title: ameniny.name ?? "",
                  isChip: true,
                )).toList() ?? [],
              ),
              ),
            ],
          );
        },
        error: (err) => Center(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.red.shade200),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.error_outline_rounded,
                    color: Colors.red.shade400, size: 32),
                const SizedBox(height: 8),
                Text(
                  "Error: $err",
                  style: TextStyle(
                    color: Colors.red.shade700,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _buildSeatSection(List<SeatModel>? seats) {
    return Obx(() {
      final table = bookingViewModel.selectedTable.value;
      if (table == null || table.seats == null || table.seats!.isEmpty) {
        return const SizedBox.shrink();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildSectionHeader("Select Seats", Icons.event_seat_rounded),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: seats?.length ?? 0,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, index) {
              final seat = seats?[index];
              return Obx(() => SeatItemWidget(
                seat: seat,
                isSelected:
                bookingViewModel.selectedSeats.any((s) => s.id == seat?.id),
                isBooked: seat?.available == false,
                onTap: () => bookingViewModel.selectSeat(seat),
              ));
            },
          ),
        ],
      );
    });
  }

  Widget _buildBookingActions() {
    return Obx(() {
      final availabilityState =
          bookingViewModel.checkAvailabilityObserver.value;

      return Column(
        children: [
          availabilityState.maybeWhen(
            loading: (msg) => Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                children: [
                  ProgressDialog(),
                  const SizedBox(height: 8),
                  Text(
                    "Checking availability...",
                    style: TextStyle(
                      color: CustomColors.secondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            success: (data) {
              if (data.data?.available == true) {
                return Column(
                  children: [
                    _buildSeatSection(data.data.seats),
                    const SizedBox(height: 24),
                    if (data.data?.bookingDetails != null)
                      buildPriceSummary(data.data),
                    const SizedBox(height: 10),
                    if (data.data?.bookingDetails != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: CustomColors.secondary.withOpacity(0.04),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: CustomColors.secondary.withOpacity(0.15)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Icon(Icons.handshake_rounded, color: CustomColors.secondary, size: 22),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "I'm Ready To Meet",
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: CustomColors.secondary,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          "Allow appointments along with table booking",
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Obx(() => Switch(
                              value: bookingViewModel.readyToMeet.value,
                              activeColor: CustomColors.secondary,
                              onChanged: (val) {
                                if(val == true && data.data?.editProfile == true){
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true, // allows full height scroll
                                    shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                                    ),
                                    builder: (context) {
                                      return HelperBottomSheet(assetImage: "assets/images/missing_profile.png",btn2Click:() {  Get.back();  },btn2Txt: "Ok" ,btn1Txt: "Cancel",btn1Click: () {  Get.back();  }, authViewModel: authViewModel,title: "Details Required!",message: "Please edit your profile and fill professionals details and pricing charges",);
                                    },
                                  );
                                  ;
                                  return;
                                }
                                bookingViewModel.readyToMeet.value = val;
                              },
                            )),
                          ],
                        ),
                      ),
                    if (data.data?.bookingDetails != null)
                      const SizedBox(height: 24),
                    if (data.data?.bookingDetails != null)
                      Obx(() => CustomGradientButton(
                        title: "Confirm Booking",
                        onTap: () => bookingViewModel.confirmBooking(
                            widget.outletModel?.id ?? "", null),
                        height: 56,
                        fontSize: 18,
                        loading: bookingViewModel
                            .confirmBookingObserver.value
                            .maybeWhen(
                            loading: (c) => true,
                            orElse: () => false),
                      )),
                  ],
                );
              } else {
                return Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.orange.shade200),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline_rounded,
                              color: Colors.orange.shade700),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              data.data?.message ??
                                  "Selected combination is not available",
                              style: TextStyle(
                                color: Colors.orange.shade700,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    CustomGradientButton(
                        height: 56,
                        fontSize: 18,
                        title: "Check Availability",
                        onTap: () {
                          if(authViewModel.userAuthenticated.value == false){
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true, // allows full height scroll
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                              ),
                              builder: (context) {
                                return  EmptyDataViewWithButton(onClick: (){
                                  Get.offAll(() => const SignInPage());
                                });
                              },
                            );
                          }
                          else{
                            bookingViewModel.checkAvailability(widget.outletModel!.id!, null);
                          }
                        }
                    )
                  ],
                );
              }
            },
            errorData: (error){
              return Column(
                children: [
                  if(error?.data?.seats != null) _buildSeatSection(error?.data?.seats),
                  const SizedBox(height: 24),
                  CustomGradientButton(
                    title: "Check Availability",
                    onTap: () {
                      if(authViewModel.userAuthenticated.value == false){
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true, // allows full height scroll
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                          ),
                          builder: (context) {
                            return  EmptyDataViewWithButton(onClick: (){
                              Get.offAll(() => const SignInPage());
                            });
                          },
                        );
                      }
                      else{
                        bookingViewModel.checkAvailability(
                            widget.outletModel!.id!, null);
                      }
                    }
                    ,
                    height: 56,
                    fontSize: 18,
                  )
                ],
              );
            },
            orElse: () {
              final hasAllSelections =
                  bookingViewModel.selectedTable.value != null;

              if (!hasAllSelections) {
                return Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.info_outline_rounded,
                          color: Colors.grey.shade600),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          "Select table and seat to check availability",
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return CustomGradientButton(
                title: "Check Availability",
                onTap: () {
                  if(authViewModel.userAuthenticated.value == false){
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true, // allows full height scroll
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                      ),
                      builder: (context) {
                        return  EmptyDataViewWithButton(onClick: (){
                          Get.offAll(() => const SignInPage());
                        });
                      },
                    );
                  }
                  else{
                    bookingViewModel.checkAvailability(
                        widget.outletModel!.id!, null);
                  }
                }
                ,
                height: 56,
                fontSize: 18,
              );
            },
          ),
        ],
      );
    });
  }

}