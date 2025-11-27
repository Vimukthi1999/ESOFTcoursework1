import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'health_records_controller.dart';

class HealthRecordsView extends GetView<HealthRecordsController> {
  const HealthRecordsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HealthRecordsView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'HealthRecordsView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
