import 'package:bayitouser/components/empty_data_view.dart';
import 'package:bayitouser/components/profile_header_component.dart';
import 'package:bayitouser/components/profile_item_component.dart';
import 'package:bayitouser/pages/change_password_page.dart';
import 'package:bayitouser/pages/privacy_security_page.dart';
import 'package:bayitouser/pages/regsiter_user_page.dart';
import 'package:bayitouser/pages/sign_in_page.dart';
import 'package:bayitouser/pages/support_page.dart';
import 'package:bayitouser/pages/transactions_page.dart';
import 'package:bayitouser/shimmer/profile_page_shimmer.dart';
import 'package:bayitouser/utils/custom_color.dart';
import 'package:bayitouser/utils/statefullwrapper.dart';
import 'package:bayitouser/view_models/auth_view_model.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get.dart';
import '../components/empty_data_view_with_button.dart';
import '../components/helper_bottom_sheet.dart';
import '../models/responseModels/auth_response_model.dart';
import '../utils/auth_utils.dart';
import '../utils/preference_manager.dart';
import 'bankaccount_page.dart';
import 'money_withdraw_page.dart';


class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final authViewModel = Get.put(AuthViewModel());
  final preferenceManager = Get.find<PreferenceManager>();

  final logOuting = false.obs;

  final version = "".obs;


  @override
  Widget build(BuildContext context) {
    return StatefulWrapper(
      onInit: (){
        _refreshData();
      },
      child: Scaffold(
        backgroundColor: CustomColors.primary,
        body: Obx(() => authViewModel.userAuthenticated.value == false ? Center(child: EmptyDataViewWithButton(onClick: () {
          Get.offAll(() => const SignInPage());
        }))
            : RefreshIndicator(
          onRefresh: _refreshData,
          child: SingleChildScrollView(
            child: Obx(() => authViewModel.fetchProfileDetailObserver.value.maybeWhen(success: (data){
              final userModel = (data as ProfileResponseModel).data;
              return Column(
                children: [
                  Obx(() =>
                      ProfileHeaderComponent(profileData:userModel,loading: logOuting.value,onLogout: (){

                        showModalBottomSheet(
                          context:
                          context,
                          isScrollControlled:
                          true, // allows full height scroll
                          shape:
                          const RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.vertical(top: Radius.circular(16)),
                          ),
                          builder:
                              (context) {
                            return HelperBottomSheet(
                                assetImage: "assets/images/log_out.png",
                                title: "Are you sure you want to log out?",
                                message: "You will need to sign in again to access your account.",
                                btn1Txt: "NO",
                                btn1Click: () {
                                  Get.back();
                                },
                                btn2Txt: "Yes",
                                authViewModel: authViewModel,
                                btn2Click: () async {
                                  Get.back();
                                  logOuting.value = true;
                                  await preferenceManager.clearAll();
                                  // await _auth.signOut();
                                  // await _googleSignIn.signOut();
                                  logOuting.value = false;
                                  Get.offAll(() => SignInPage());
                                });
                          },
                        );
                        // logOutConfirmationDialog(userModel);
                      }),
                  ),
                  const SizedBox(height: 30),
                  (userModel?.primaryAccountId == null)  ? InkWell(onTap: (){
                    Get.to(() => const BankAccountPage());
                  },child: Container(padding: EdgeInsets.all(10),decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: CustomColors.red.withOpacity(0.5)),child: Row(children: [Icon(Icons.error,size: 20,color: CustomColors.primary),Text("  Account Details Required",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w700),)],),)) : ProfileItemComponent(
                    icon: Icons.account_balance,
                    title: "Account Settings",
                    onTap: () {
                      Get.to(() => MoneyWithdrawPage());
                    },
                  ),
                  const DottedLine(dashColor: CustomColors.darkGray),
                  ProfileItemComponent(
                    icon: Icons.access_time_sharp,
                    title: "Transactions",
                    onTap: () {
                      Get.to(() => TransactionsPage());
                    },
                  ),
                  const DottedLine(dashColor: CustomColors.darkGray),
                  ProfileItemComponent(
                    icon: Icons.edit_outlined,
                    title: "Edit Profile",
                    onTap: () {
                      Get.to(() => RegisterUserPage(userModel: userModel));
                    },
                  ),
                  const DottedLine(dashColor: CustomColors.darkGray),
                  ProfileItemComponent(
                    icon: Icons.password,
                    title: "Change Password",
                    onTap: () {
                      Get.to(() => ChangePasswordPage(profileData: userModel));
                    },
                  ),
                  const DottedLine(dashColor: CustomColors.darkGray),
                  ProfileItemComponent(
                    icon: Icons.delete,
                    title: "Delete Account",
                    onTap: () {
                      final supportData = (data as ProfileResponseModel).support;
                      Get.to(() => SupportPage(supportData: supportData));
                    },
                  ),
                  const DottedLine(dashColor: CustomColors.darkGray),
                  ProfileItemComponent(
                    icon: Icons.security_outlined,
                    title: "Privacy & Security",
                    onTap: () {
                      Get.to(() => const PrivacySecurityPage());
                    },
                  ),
                  DottedLine(dashColor: CustomColors.darkGray),
                  // ProfileItemComponent(
                  //   icon: Icons.settings_outlined,
                  //   title: "Settings",
                  // ),
                  ProfileItemComponent(
                    icon: Icons.help_outline_rounded,
                    title: "Help & Support",
                    onTap: () {
                      final supportData = (data as ProfileResponseModel).support;
                      Get.to(() => SupportPage(supportData: supportData));
                    },
                  ),
                  Obx(
                        () => Text(
                        "V ${version.value ?? ""}",
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight:
                            FontWeight.w600,
                            color: CustomColors
                                .textColor)),
                  ),
                ],
              );
            },loading: (ds) => const ProfilePageShimmer(),orElse: () => const SizedBox(height:400,child: Center(child: EmptyDataView(text: "Something went wrong please try again")))),
            ),
          ),
        )
        ),
      ),
    );
  }

  Future<void> _refreshData() async {
    authViewModel.fetchProfileDetails();
    version.value = await AuthUtils.getAppVersion() ?? "";
  }
}
