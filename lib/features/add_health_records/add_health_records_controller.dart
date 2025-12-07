import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:health_mate/database/health_record_model.dart';

import '../bottom_navbar/bottom_navbar_controller.dart';
import '../../database/db_handler_controller.dart';

class AddHealthRecordsController extends GetxController {
  TextEditingController dateController = TextEditingController();
  TextEditingController stepsWalkedController = TextEditingController();
  TextEditingController caloriesBurnedController = TextEditingController();
  TextEditingController waterIntakeController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  late DbHandlerController dbController;
  late BottomNavbarController bottomNavbarController;

  @override
  void onInit() {
    super.onInit();
    dbController = Get.find<DbHandlerController>();
    bottomNavbarController = Get.find<BottomNavbarController>();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    dateController.dispose();
    stepsWalkedController.dispose();
    caloriesBurnedController.dispose();
    waterIntakeController.dispose();
  }

  void submitHealthRecord() {
    if (formKey.currentState!.validate()) {
      dbController
          .initializeDB()
          .whenComplete(() async {
            HealthRecord record = HealthRecord(
              date: dateController.text,
              steps: int.parse(stepsWalkedController.text),
              calories: int.parse(caloriesBurnedController.text),
              water: int.parse(waterIntakeController.text),
            );
            List<HealthRecord> listOfRecords = [record];
            dbController.insertHealthRecord(listOfRecords);
          })
          .then((value) {
            Get.snackbar(
              'Success',
              'Health record added successfully',
              duration: const Duration(seconds: 3),
              snackPosition: SnackPosition.BOTTOM,
            );

            // Future.delayed(const Duration(seconds: 3), () {
            //   bottomNavbarController.changePageIndex(2);
            // });
          });
    }
    ;
  }
}
