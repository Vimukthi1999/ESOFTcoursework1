import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:health_mate/database/health_record_model.dart';
import '../../database/db_handler_controller.dart';

class HealthRecordsController extends GetxController {
  TextEditingController dateController = TextEditingController();
  TextEditingController stepsWalkedController = TextEditingController();
  TextEditingController caloriesBurnedController = TextEditingController();
  TextEditingController waterIntakeController = TextEditingController();
  late DbHandlerController dbController;
  // var recordList = <HealthRecord>[].obs;
  // var recordList = Future<List<HealthRecord>>.value([]).obs;
  // var recordList = Rx<Future<List<HealthRecord>>>(Future.value([]));
  // late Rx<Future<List<HealthRecord>>> recordList;
  var refreshList = 0.obs;
  var searchQuery = ''.obs;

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
    dateController.dispose();
    stepsWalkedController.dispose();
    caloriesBurnedController.dispose();
    waterIntakeController.dispose();
  }

  Future<void> updateHealthRecord(int id) async {
    HealthRecord record = HealthRecord(
      id: id,
      date: dateController.text,
      steps: int.parse(stepsWalkedController.text),
      calories: int.parse(caloriesBurnedController.text),
      water: int.parse(waterIntakeController.text),
    );

    await dbController.updateHealthRecord(record);
    refreshList.value++;
    Get.back();
  }

  Future<void> deleteRecord(int id) async {
    await dbController.deleteHealthRecord(id);
    refreshList.value++;
  }
}
