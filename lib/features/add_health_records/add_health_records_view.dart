import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'add_health_records_controller.dart';
import '../../utils/text_card.dart';

class AddHealthRecordsView extends GetView<AddHealthRecordsController> {
  AddHealthRecordsView({super.key});
  final controller = Get.put(AddHealthRecordsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Health Record', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)), centerTitle: true),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  
                  // date
                  textCard(
                    'Enter date,',
                    'Enter record date here',
                    controller.dateController,
                    () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(1950),
                        lastDate: DateTime(2100),
                      );

                      if (pickedDate != null) {
                        String formattedDate = DateFormat(
                          'yyyy-MM-dd',
                        ).format(pickedDate);
                        controller.dateController.text = formattedDate;
                      }
                    },
                    true,
                    Theme.of(context).colorScheme.primary,
                    Icons.calendar_today,
                  ),
                  SizedBox(height: 10),

                  // steps
                  textCard(
                    'Enter your step count,',
                    'Enter your total step count for today',
                    controller.stepsWalkedController,
                    null,
                    false,
                    Colors.black,
                    Icons.directions_run_rounded,
                  ),
                  SizedBox(height: 10),

                  // calories
                  textCard(
                    'Enter calories burned,',
                    'Enter your burned calorie count here',
                    controller.caloriesBurnedController,
                    null,
                    false,
                    Colors.red,
                    Icons.fitness_center_rounded,
                  ),
                  SizedBox(height: 10),

                  // water
                  textCard(
                    'Enter water intake (ml),',
                    'Enter your water intake amount here',
                    controller.waterIntakeController,
                    null,
                    false,
                    Colors.blue,
                    Icons.water_drop_rounded,
                  ),
                  SizedBox(height: 25),

                  ElevatedButton(
                    onPressed: () => controller.submitHealthRecord(),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Text('Submit Record'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
