import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome to HeathMate'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row(
            //   children: [
            //     Image.asset('assets/calender.png', height: 100, width: 100),
            //     const Text(
            //       'Welcome to HeathMate',
            //       style: TextStyle(fontSize: 18),
            //     ),
            //   ],
            // ),
        
            SizedBox(height: 20),
        
            buildCard('assets/calender.png'),
            buildCard('assets/calender.png'),
        
            
            
          ],
        ),
      ),
    );
  }

  Widget buildCard(String iconName) {
    return Card(
            elevation: 1,
            // shadowColor: color,
            // surfaceTintColor: Colors.amber,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(iconName, height: 100, width: 100),
                  Text('lbltext', style: TextStyle(fontSize: 14)),
                 
                ],
              ),
            ),
          );
  }
}
