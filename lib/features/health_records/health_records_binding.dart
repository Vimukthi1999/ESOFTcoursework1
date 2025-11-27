import 'package:get/get.dart';

import 'health_records_controller.dart';

class HealthRecordsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HealthRecordsController>(
      () => HealthRecordsController(),
    );
  }
}
