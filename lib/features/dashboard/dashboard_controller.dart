import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../database/db_handler_controller.dart';

class DashboardController extends GetxController {
  var todayDate = ''.obs;
  var todaySteps = 0.obs;
  var todayCalories = 0.obs;
  var todayWaterIntake = 0.obs;
  late DbHandlerController dbController;

  @override
  void onInit() {
    super.onInit();
    dbController = Get.find<DbHandlerController>();
    todayDate.value = getTodayDate();
    setValues();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  String getTodayDate() {
    DateTime now = DateTime.now();

    String formattedDate = DateFormat('yyyy-MM-dd').format(now);
    return formattedDate;
  }

  Future<void> setValues() async {
    String date = await getTodayDate();
    var record = await dbController.getRecordsByDate(date);

    if (record.isNotEmpty) {
      todaySteps.value = record[0].steps;
      todayCalories.value = record[0].calories;
      todayWaterIntake.value = record[0].water;
    }
    // refreshList.value++;
  }
}
