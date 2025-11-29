import 'package:get/get.dart';

import 'add_health_records_controller.dart';

class AddHealthRecordsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddHealthRecordsController>(
      () => AddHealthRecordsController(),
      // fenix: true,
    );
  }
}
