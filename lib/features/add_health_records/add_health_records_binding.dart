import 'package:get/get.dart';

import '../bottom_navbar/bottom_navbar_controller.dart';
import 'add_health_records_controller.dart';

class AddHealthRecordsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddHealthRecordsController>(
      () => AddHealthRecordsController(),
      // fenix: true,
    );
    Get.put(BottomNavbarController());
  }
}
