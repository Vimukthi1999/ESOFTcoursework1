import 'package:get/get.dart';

import '../database/db_handler_controller.dart';
import '../database/health_record_model.dart';

class HealthRecordsController extends GetxController {

  late DbHandlerController dbController;
  var recordList = <HealthRecord>[].obs;
  // var recordList = Future<List<HealthRecord>>.value([]).obs;
  // var recordList = Rx<Future<List<HealthRecord>>>(Future.value([]));
  // late Rx<Future<List<HealthRecord>>> recordList;

  @override
  void onInit() {
    super.onInit();
    dbController = Get.find<DbHandlerController>();
    // recordList = dbController.retrieveUsers().obs;
    readHealthRecords();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<List<HealthRecord>> readHealthRecords() async{
    final result = await dbController.retrieveUsers();
    recordList.value = result;
    return result;
  }

  void deleteRecord(int id) {
    dbController.deleteUser(id);
  }
}
