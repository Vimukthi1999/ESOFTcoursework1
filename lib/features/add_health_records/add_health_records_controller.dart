import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:health_mate/features/database/health_record_model.dart';

import '../database/db_handler_controller.dart';

class AddHealthRecordsController extends GetxController {

  TextEditingController dateController = TextEditingController();
  TextEditingController stepsWalkedController = TextEditingController();
  TextEditingController caloriesBurnedController = TextEditingController();
  TextEditingController waterIntakeController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  late DbHandlerController dbController;

  @override
  void onInit() {
    super.onInit();
    dbController = Get.find<DbHandlerController>();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void submitHealthRecord() {

    if (formKey.currentState!.validate()) {
      dbController.initializeDB().whenComplete(() async {
        HealthRecord record = HealthRecord(
          date: dateController.text,
          steps: int.parse(stepsWalkedController.text),
          calories: int.parse(caloriesBurnedController.text),
          water: int.parse(waterIntakeController.text),
        );
        List<HealthRecord> listOfRecords = [record];
        dbController.insertHealthRecord(listOfRecords);
        // log('Inserted Record: ${record.date.toString()}');
      });
    };
  }
}
