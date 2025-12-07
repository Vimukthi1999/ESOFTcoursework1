import 'package:get/get.dart';

import '../features/bottom_navbar/bottom_navbar_binding.dart';
import '../features/bottom_navbar/bottom_navbar_view.dart';
import '../features/add_health_records/add_health_records_binding.dart';
import '../features/add_health_records/add_health_records_view.dart';
import '../features/dashboard/dashboard_binding.dart';
import '../features/dashboard/dashboard_view.dart';
import '../features/health_records/health_records_binding.dart';
import '../features/health_records/health_records_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.BOTTOM_NAVBAR;

  static final routes = [
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: _Paths.HEALTH_RECORDS,
      page: () => HealthRecordsView(),
      binding: HealthRecordsBinding(),
    ),
    GetPage(
      name: _Paths.ADD_HEALTH_RECORDS,
      page: () => AddHealthRecordsView(),
      binding: AddHealthRecordsBinding(),
    ),
    GetPage(
      name: _Paths.BOTTOM_NAVBAR,
      page: () => BottomNavbarView(),
      binding: BottomNavbarBinding(),
    ),
  ];
}
