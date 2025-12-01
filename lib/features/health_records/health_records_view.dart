import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:health_mate/features/database/health_record_model.dart';

import 'health_records_controller.dart';

class HealthRecordsView extends GetView<HealthRecordsController> {
   HealthRecordsView({super.key});

  final controller = Get.put(HealthRecordsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HealthRecordsView'), centerTitle: true),
      body: FutureBuilder(
        future: controller.dbController.retrieveUsers(),
        builder: (BuildContext context, AsyncSnapshot<List<HealthRecord>> snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data?.length,
              itemBuilder: (BuildContext context, int index) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      // width: w,
                      height: 80.0,
                      child: Column(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Text("Date	- ${snapshot.data![index].date}"),
                                Text(
                                  "Steps	- ${snapshot.data![index].steps.toString()}",
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Text(
                                        "Calories	- ${snapshot.data![index].calories.toString()}",
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    alignment: Alignment.centerRight,
                                    child: IconButton(
                                      onPressed: () {
                                        // controller.dbController.deleteUser(
                                        //   snapshot.data![index].id!,
                                        // );
                                        controller.deleteRecord(snapshot.data![index].id!);
                                        // setState(() {
                                        //   snapshot.data!.remove(
                                        //     snapshot.data![index],
                                        //   );
                                        // });
                                      },
                                      icon: const Icon(Icons.delete),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
