import 'package:bayitouser/components/custom_textfield.dart';
import 'package:bayitouser/components/primary_button.dart';
import 'package:bayitouser/pages/location_picker_page.dart';
import 'package:bayitouser/utils/custom_color.dart';
import 'package:bayitouser/view_models/auth_view_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../models/responseModels/auth_response_model.dart';

class RegisterUserPage extends StatefulWidget {
  final ProfileData? userModel;
  const RegisterUserPage({super.key, this.userModel});

  @override
  State<RegisterUserPage> createState() => _RegisterUserPageState();
}

class _RegisterUserPageState extends State<RegisterUserPage> {
  final authViewModel = Get.find<AuthViewModel>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      authViewModel.fetchDesignations();
      if (widget.userModel != null) {
        authViewModel.populateUserFields(widget.userModel);
      }
    });
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      locale: const Locale('en', 'GB'),
    );
    if (picked != null) {
      authViewModel.dobController.text = DateFormat('dd/MM/yyyy').format(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.white,
      appBar: AppBar(
        title: Text(widget.userModel != null ? "Edit Profile" : "Register Profile", style: const TextStyle(color: CustomColors.secondary, fontWeight: FontWeight.bold)),
        backgroundColor: CustomColors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Account Type", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: CustomColors.secondary)),
            const SizedBox(height: 12),
            Obx(() => Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => authViewModel.userType.value = "user",
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: authViewModel.userType.value == "user" ? CustomColors.secondary : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: CustomColors.secondary),
                      ),
                      child: Text(
                        "User",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: authViewModel.userType.value == "user" ? Colors.white : CustomColors.secondary,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: GestureDetector(
                    onTap: () => authViewModel.userType.value = "professional",
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: authViewModel.userType.value == "professional" ? CustomColors.secondary : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: CustomColors.secondary),
                      ),
                      child: Text(
                        "Professional",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: authViewModel.userType.value == "professional" ? Colors.white : CustomColors.secondary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            )),
            const SizedBox(height: 25),
            const Text("Personal Details", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: CustomColors.secondary)),
            const SizedBox(height: 15),
            CustomTextFieldComponent(
              hintText: "Full Name",
              textController: authViewModel.fullNameController,
              prefixIcon: const Icon(Icons.person_outline, color: CustomColors.secondary),
            ),
            const SizedBox(height: 15),
            GestureDetector(
              onTap: () => _selectDate(context),
              child: AbsorbPointer(
                child: CustomTextFieldComponent(
                  hintText: "Date of Birth",
                  textController: authViewModel.dobController,
                  prefixIcon: const Icon(Icons.calendar_today_outlined, color: CustomColors.secondary),
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Text("Gender", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: CustomColors.secondary)),
            Obx(() => Row(
              children: [
                Radio<String>(
                  value: "Male",
                  groupValue: authViewModel.gender.value,
                  onChanged: (value) => authViewModel.gender.value = value!,
                  activeColor: CustomColors.secondary,
                ),
                const Text("Male"),
                Radio<String>(
                  value: "Female",
                  groupValue: authViewModel.gender.value,
                  onChanged: (value) => authViewModel.gender.value = value!,
                  activeColor: CustomColors.secondary,
                ),
                const Text("Female"),
                Radio<String>(
                  value: "Other",
                  groupValue: authViewModel.gender.value,
                  onChanged: (value) => authViewModel.gender.value = value!,
                  activeColor: CustomColors.secondary,
                ),
                const Text("Other"),
              ],
            )),
            const SizedBox(height: 20),
            Obx(() {
              if (authViewModel.userType.value != "professional") {
                return const SizedBox.shrink();
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  const Text("Professional Details", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: CustomColors.secondary)),
                  const SizedBox(height: 15),
                  const Text("Select Designations", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: CustomColors.secondary)),
                  const SizedBox(height: 10),
                  CustomTextFieldComponent(
                    hintText: "Search Profession / Designation",
                    textController: authViewModel.designationSearchController,
                    onChanged: (val) => authViewModel.designationSearchQuery.value = val,
                    prefixIcon: const Icon(Icons.search, color: CustomColors.secondary),
                  ),
                  const SizedBox(height: 15),
                  Obx(() {
                    if (authViewModel.fetchDesignationsObserver.value.maybeWhen(loading: (_) => true, orElse: () => false)) {
                      return const Center(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(),
                          Text("Loading...", style: TextStyle(fontSize: 15, color: CustomColors.secondary, fontWeight: FontWeight.w600)),
                        ],
                      ));
                    }
                    final list = authViewModel.filteredDesignations;
                    if (list.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: Text("No designations found", style: TextStyle(color: Colors.grey)),
                      );
                    }
                    return SizedBox(
                      width: double.infinity,
                      height: 300,
                      child: SingleChildScrollView(child: Wrap(
                        spacing: 8,
                        children: list.map((designation) {
                          return Obx(() {
                            final isSelected = authViewModel.selectedDesignations.contains(designation.id);
                            return FilterChip(
                              label: Text(designation.name ?? ""),
                              selected: isSelected,
                              onSelected: (selected) {
                                if (selected) {
                                  authViewModel.selectedDesignations.add(designation.id!);
                                } else {
                                  authViewModel.selectedDesignations.remove(designation.id);
                                }
                              },
                              selectedColor: CustomColors.secondary.withOpacity(0.2),
                              checkmarkColor: CustomColors.secondary,
                            );
                          });
                        }).toList(),
                      ),),
                    );
                  }),
                  const SizedBox(height: 15),
                  const Text("Charges per Hour", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: CustomColors.secondary)),
                  const SizedBox(height: 10),
                  CustomTextFieldComponent(
                    hintText: "Charges per Hour",
                    textController: authViewModel.perHourController,
                    keyboardType: TextInputType.number,
                    prefixIcon: const Icon(Icons.currency_rupee, color: CustomColors.secondary),
                  ),
                  const SizedBox(height: 20),
                ],
              );
            }),
            const SizedBox(height: 20),
            const Text("Location Details", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: CustomColors.secondary)),
            const SizedBox(height: 10),
            InkWell(
              onTap: () => Get.to(() => const LocationPickerPage()),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: CustomColors.secondary.withOpacity(0.5)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.map_outlined, color: CustomColors.secondary),
                    SizedBox(width: 10),
                    Text("Pick Location from Map", style: TextStyle(color: CustomColors.secondary, fontWeight: FontWeight.w500)),
                    Spacer(),
                    Icon(Icons.arrow_forward_ios, size: 16, color: CustomColors.secondary),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),
            CustomTextFieldComponent(
              hintText: "Address Line 1",
              textController: authViewModel.address1Controller,
              prefixIcon: const Icon(Icons.location_on_outlined, color: CustomColors.secondary),
            ),
            const SizedBox(height: 15),
            CustomTextFieldComponent(
              hintText: "Address Line 2",
              textController: authViewModel.address2Controller,
              prefixIcon: const Icon(Icons.location_on_outlined, color: CustomColors.secondary),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: CustomTextFieldComponent(
                    hintText: "City",
                    textController: authViewModel.cityController,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: CustomTextFieldComponent(
                    hintText: "State",
                    textController: authViewModel.stateController,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            CustomTextFieldComponent(
              hintText: "Pincode",
              textController: authViewModel.pincodeController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            // const Text("Referral Code (Optional)", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: CustomColors.secondary)),
            // const SizedBox(height: 10),
            // CustomTextFieldComponent(
            //   hintText: "Referral Code",
            //   textController: authViewModel.referralCodeController,
            //   prefixIcon: const Icon(Icons.card_giftcard, color: CustomColors.secondary),
            // ),
            const SizedBox(height: 30),
            PrimaryButton(
              buttonTxt: widget.userModel != null ? "Update Profile" : "Register Now",
              observer: authViewModel.registerUserObserver,
              buttonClick: () {
                authViewModel.registerUser(widget.userModel != null ? true : false);
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
