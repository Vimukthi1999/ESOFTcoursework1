import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';

import '../../database/db_handler_controller.dart';
import 'bottom_navbar_controller.dart';

class BottomNavbarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomNavbarController>(
      () => BottomNavbarController(),
    );
    Get.put(DbHandlerController());
  }
}
