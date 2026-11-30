import 'package:bayitouser/pages/sign_in_page.dart';
import 'package:bayitouser/utils/custom_color.dart';
import 'package:bayitouser/utils/statefullwrapper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/requestModels/auth_request_model.dart';
import '../utils/auth_utils.dart';
import '../utils/snack_bar_extension.dart';
import '../view_models/auth_view_model.dart';
import 'google_map_test_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final authViewModel = Get.put(AuthViewModel());


  @override
  Widget build(BuildContext context) {
    return StatefulWrapper(
      onInit: ()  async {
       // final location = await authViewModel.fetchCurrentLocation();
       // authViewModel.fetchDesignations();
       // if(location == null ){
       //   Get.showCustomSnackBar(title: 'Error', message: "Location is required.Please enable location and continue");
       //   return;
       // }
       //
       //  AuthUtils.getAppVersion().then((version) => authViewModel.validateVersion(ValidateVersionRequestModel(version: version)));
      },
      child: Scaffold(
        backgroundColor: CustomColors.primary,
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              InkWell(
                onTap: (){
                  Get.to(() => const GoogleMapTestPage());
                },
                  child: Image.asset("assets/images/bayitoLogo2.png",width: 200,height: 100,)),


              const Spacer(),
              const SizedBox(width: 20,height: 20,child: CircularProgressIndicator(color: CustomColors.secondary,strokeWidth: 1,)),
              const SizedBox(width: 20,height: 20)
            ],
          ),
        ),
      ),
    );
  }
}