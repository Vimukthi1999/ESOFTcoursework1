import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'add_health_records_controller.dart';

class AddHealthRecordsView extends GetView<AddHealthRecordsController> {
  const AddHealthRecordsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AddHealthRecordsView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'AddHealthRecordsView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
