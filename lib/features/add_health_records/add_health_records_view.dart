import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'add_health_records_controller.dart';

class AddHealthRecordsView extends GetView<AddHealthRecordsController> {
  AddHealthRecordsView({super.key});
  final controller = Get.put(AddHealthRecordsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Health Record'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                textCard(
                  'Enter your step count,',
                  'Enter your total step count for today',
                  controller.stepsWalkedController,
                ),
                SizedBox(height: 10),

                textCard(
                  'Enter calories burned,',
                  'Enter your burned calorie count here',
                  controller.caloriesBurnedController,
                ),
                SizedBox(height: 10),

                textCard(
                  'Enter water intake,',
                  'Enter your water intake amount here',
                  controller.waterIntakeController,
                ),
                SizedBox(height: 10),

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
    );
  }

  Widget textCard(
    String lbltext,
    String hinttext,
    TextEditingController controller,
  ) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(lbltext),
            TextFormField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: hinttext,
                hintStyle: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                  fontWeight: FontWeight.normal,
                ),
              ),
              validator: (value) => value!.isEmpty ? 'This field cannot be empty' : null,
              // style: Theme.of(context).textTheme.labelLarge,
            ),
          ],
        ),
      ),
    );
  }
}
