import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DashboardView'),
        centerTitle: true,
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //       showUnselectedLabels: true,
      //       showSelectedLabels: true,
      //       // onTap: landingPageController.changeTabIndex,
      //       // currentIndex: landingPageController.tabIndex.value,
      //       backgroundColor: Color.fromRGBO(36, 54, 101, 1.0),
      //       unselectedItemColor: Colors.white.withOpacity(0.5),
      //       selectedItemColor: Colors.white,
      //       // unselectedLabelStyle: unselectedLabelStyle,
      //       // selectedLabelStyle: selectedLabelStyle,
      //       items: [
      //         BottomNavigationBarItem(
      //           icon: Container(
      //             margin: EdgeInsets.only(bottom: 7),
      //             child: Icon(
      //               Icons.home,
      //               size: 20.0,
      //             ),
      //           ),
      //           label: 'Home',
      //           backgroundColor: Color.fromRGBO(36, 54, 101, 1.0),
      //         ),
      //         BottomNavigationBarItem(
      //           icon: Container(
      //             margin: EdgeInsets.only(bottom: 7),
      //             child: Icon(
      //               Icons.search,
      //               size: 20.0,
      //             ),
      //           ),
      //           label: 'Explore',
      //           backgroundColor: Color.fromRGBO(36, 54, 101, 1.0),
      //         ),
      //         BottomNavigationBarItem(
      //           icon: Container(
      //             margin: EdgeInsets.only(bottom: 7),
      //             child: Icon(
      //               Icons.location_history,
      //               size: 20.0,
      //             ),
      //           ),
      //           label: 'Places',
      //           backgroundColor: Color.fromRGBO(36, 54, 101, 1.0),
      //         ),
      //         BottomNavigationBarItem(
      //           icon: Container(
      //             margin: EdgeInsets.only(bottom: 7),
      //             child: Icon(
      //               Icons.settings,
      //               size: 20.0,
      //             ),
      //           ),
      //           label: 'Settings',
      //           backgroundColor: Color.fromRGBO(36, 54, 101, 1.0),
      //         ),
      //       ],
      //     ),
      
      body: const Center(
        child: Text(
          'DashboardView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
