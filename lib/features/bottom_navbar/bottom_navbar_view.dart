import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:health_mate/features/add_health_records/add_health_records_view.dart';
import 'package:health_mate/features/dashboard/dashboard_view.dart';
import 'package:health_mate/features/health_records/health_records_view.dart';

import 'bottom_navbar_controller.dart';

class BottomNavbarView extends GetView<BottomNavbarController> {
   BottomNavbarView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => IndexedStack(
            index: controller.pageIndex.value,
            children: [
              DashboardView(),
              AddHealthRecordsView(),
              HealthRecordsView(),
            ],
          )),
      bottomNavigationBar: Obx(
        ()=> BottomNavigationBar(
          showUnselectedLabels: true,
          showSelectedLabels: true,
          onTap: controller.changePageIndex,
          currentIndex: controller.pageIndex.value,
          backgroundColor: Colors.grey[200],
          unselectedItemColor: Colors.grey[400],
          items: [
            BottomNavigationBarItem(
              icon: Container(
                margin: EdgeInsets.only(bottom: 7),
                child: Icon(Icons.home, size: 20.0),
              ),
              label: 'Home',
              // backgroundColor: Color.fromRGBO(36, 54, 101, 1.0),
            ),
            BottomNavigationBarItem(
              icon: Container(
                margin: EdgeInsets.only(bottom: 7),
                child: Icon(Icons.add, size: 20.0),
              ),
              label: 'Add Record',
              // backgroundColor: Color.fromRGBO(36, 54, 101, 1.0),
            ),
            BottomNavigationBarItem(
              icon: Container(
                margin: EdgeInsets.only(bottom: 7),
                child: Icon(Icons.manage_search_rounded, size: 20.0),
              ),
              label: 'My Records',
              // backgroundColor: Color.fromRGBO(36, 54, 101, 1.0),
            ),
          ],
        ),
      ),
    );
  }
}
