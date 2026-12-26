import 'package:bayitouser/pages/favorite_page.dart';
import 'package:bayitouser/pages/profile_page.dart';
import 'package:bayitouser/pages/bayito_star_page.dart';
import 'package:bayitouser/view_models/star_view_model.dart';
import 'package:bayitouser/view_models/auth_view_model.dart';
import 'package:get/get.dart';
import 'package:bayitouser/pages/reservation_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/custom_color.dart';
import 'home_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;
  dynamic _selectedPageIndex;
  late List<Widget> _pages;
  late PageController _pageController;
  final StarViewModel _starViewModel = Get.put(StarViewModel());

  @override
  void initState() {
    super.initState();

    _selectedPageIndex = 0;
    _pages = [
      HomePage(),
      const ReservationPage(showBackArrow: false),
      FavoritePage(),
      const BayitoStarPage(),
      const ProfilePage(),
    ];
    _pageController = PageController(initialPage: _selectedPageIndex);
    // load Bayito Star early so the tab badge shows levels ready to claim / new codes
    if (Get.isRegistered<AuthViewModel>() && Get.find<AuthViewModel>().userAuthenticated.value) {
      _starViewModel.fetch(silent: true);
    }
  }

  Future<bool> _onWillPop() async {
    if (_selectedIndex != 0) {
      setState(() {
        _selectedIndex = 0;
        _pageController.jumpToPage(_selectedIndex);
      });
      return false;
    } else {
      bool confirmExit = await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Confirm Exit',style: TextStyle(color: CustomColors.secondary),),
          content: const Text('Are you sure you want to exit the app?',style: TextStyle(color: CustomColors.secondary)),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.pop(context,false);
                // Get.back(result: false);
              },
              child: const Text('No',style: TextStyle(color: CustomColors.secondary)),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context,true);

                // Get.back(result: true);
              },
              child: const Text('Yes',style: TextStyle(color: CustomColors.secondary)),
            ),
          ],
        ),
      );
      return confirmExit;
    }
  }

  void _onItemTapped(int index) {
    if (index == 3) _starViewModel.fetch(silent: true);
    setState(() {
      _selectedIndex = index;
      _pageController.jumpToPage(_selectedIndex);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        if (!didPop) {
          bool canPop = await _onWillPop();
          if (!canPop) {
          } else {
            SystemNavigator.pop();
          }
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: _pages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: CustomColors.secondary,        // 👈 inline colour
          type: BottomNavigationBarType.fixed,
          selectedItemColor: CustomColors.white,
          unselectedIconTheme: const IconThemeData(
            color: CustomColors.midGray,
          ),
          unselectedItemColor: CustomColors.midGray,
          selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 10,
              color: CustomColors.white),
          unselectedLabelStyle: const TextStyle(
              color: CustomColors.gray,
              fontSize: 10,
              fontWeight: FontWeight.w500),
          items: [
            BottomNavigationBarItem(
              icon: _selectedIndex == 0
                  ? const Icon(Icons.home_filled,size: 30,)
                  : const Icon(Icons.home_outlined,size: 30,),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: _selectedIndex == 1
                  ? const Icon(Icons.check_circle,size: 30,)
                  : const Icon(Icons.check_circle_outline,size: 30,),
              label: 'Reservations',
            ),
            BottomNavigationBarItem(
              icon: _selectedIndex == 2
                  ? const Icon(Icons.favorite,size: 30)
                  : const Icon(Icons.favorite_border,size: 30),
              label: 'Favourites',
            ),
            BottomNavigationBarItem(
              icon: Obx(() {
                final count = _starViewModel.badgeCount;
                final icon = Icon(
                  _selectedIndex == 3 ? Icons.star_rounded : Icons.star_outline_rounded,
                  size: 30,
                  color: _selectedIndex == 3 ? CustomColors.orange : null,
                );
                if (count <= 0) return icon;
                return Badge(
                  label: Text('$count', style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800)),
                  backgroundColor: CustomColors.orange,
                  textColor: CustomColors.secondary,
                  child: icon,
                );
              }),
              label: 'Bayito Star',
            ),
            BottomNavigationBarItem(
              icon: _selectedIndex == 4
                  ? const Icon(Icons.person,size: 30,)
                  : const Icon(Icons.person_outline,size: 30),
              label: 'Profile',
            ),
          ],
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}