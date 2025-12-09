import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  final controller = Get.put(DashboardController());

  DashboardView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Welcome to HeathMate',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Today Summary',
                  style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
                ),

                SizedBox(height: 10),

                buildCard(
                  'assets/calender.png',
                  'Today,',
                  controller.todayDate.value,
                  Colors.grey,
                ),
                SizedBox(height: 10),
                buildCard(
                  'assets/steps.png',
                  'Steps Walked,',
                  controller.todaySteps.value.toString(),
                  Colors.green,
                ),
                SizedBox(height: 10),
                buildCard(
                  'assets/calories.png',
                  'Calories Burned,',
                  controller.todayCalories.value.toString(),
                  Colors.red,
                ),
                SizedBox(height: 10),
                buildCard(
                  'assets/water.png',
                  'Water Intake (ml),',
                  controller.todayWaterIntake.value.toString(),
                  Colors.blue,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildCard(String iconName, String title, String value, Color color) {
    return Card(
      elevation: 1,
      // shadowColor: color,
      surfaceTintColor: color,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(iconName, height: 80, width: 80),
            SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(value, style: TextStyle(fontSize: 20)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
