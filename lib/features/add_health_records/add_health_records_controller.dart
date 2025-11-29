import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

class AddHealthRecordsController extends GetxController {

  TextEditingController stepsWalkedController = TextEditingController();
  TextEditingController caloriesBurnedController = TextEditingController();
  TextEditingController waterIntakeController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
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
    if(formKey.currentState!.validate()){
      
    };
  }
}
