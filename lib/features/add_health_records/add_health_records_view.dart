import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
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
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  // Card(
                  //   elevation: 1,
                  //   child: Padding(
                  //     padding: const EdgeInsets.all(10.0),
                  //     child: Column(
                  //       crossAxisAlignment: CrossAxisAlignment.start,
                  //       children: [
                  //         Text('date'),
                  //         TextField(
                  //           controller: controller.dateController,
                  //           //editing controller of this TextField
                  //           decoration: InputDecoration(
                  //             icon: Icon(
                  //               Icons.calendar_today,
                  //             ), //icon of text field
                  //             labelText: "Enter Date", //label text of field
                  //           ),
                  //           readOnly: true,

                  //           //set it true, so that user will not able to edit text
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // ),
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
                  ),
                  SizedBox(height: 10),

                  textCard(
                    'Enter your step count,',
                    'Enter your total step count for today',
                    controller.stepsWalkedController,
                    null,
                    false,
                  ),
                  SizedBox(height: 10),

                  textCard(
                    'Enter calories burned,',
                    'Enter your burned calorie count here',
                    controller.caloriesBurnedController,
                    null,
                    false,
                  ),
                  SizedBox(height: 10),

                  textCard(
                    'Enter water intake,',
                    'Enter your water intake amount here',
                    controller.waterIntakeController,
                    null,
                    false,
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
      ),
    );
  }

  Widget textCard(
    String lbltext,
    String hinttext,
    TextEditingController controller,
    Function()? onTap,
    bool isReadonly,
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
              readOnly: isReadonly,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: hinttext,
                hintStyle: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                  fontWeight: FontWeight.normal,
                ),
              ),
              validator: (value) =>
                  value!.isEmpty ? 'This field cannot be empty' : null,
              // style: Theme.of(context).textTheme.labelLarge,
              onTap: onTap,
            ),
          ],
        ),
      ),
    );
  }
}
