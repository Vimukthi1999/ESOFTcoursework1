import 'package:get/get.dart';

import '../add_health_records/add_health_records_binding.dart';
import '../add_health_records/add_health_records_view.dart';
import '../dashboard/dashboard_binding.dart';
import '../dashboard/dashboard_view.dart';
import '../health_records/health_records_binding.dart';
import '../health_records/health_records_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.DASHBOARD;

  static final routes = [
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: _Paths.HEALTH_RECORDS,
      page: () => const HealthRecordsView(),
      binding: HealthRecordsBinding(),
    ),
    GetPage(
      name: _Paths.ADD_HEALTH_RECORDS,
      page: () => const AddHealthRecordsView(),
      binding: AddHealthRecordsBinding(),
    ),
  ];
}
