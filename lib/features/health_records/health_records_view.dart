import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:health_mate/database/health_record_model.dart';
import 'package:intl/intl.dart';

import '../../utils/text_card.dart';
import 'health_records_controller.dart';

class HealthRecordsView extends GetView<HealthRecordsController> {
  HealthRecordsView({super.key});

  final controller = Get.put(HealthRecordsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('View Health Records'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search by date",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                // controller.searchQuery.value = value.toLowerCase();
              },
            ),
          ),

          Expanded(
            child: Obx(
              () => controller.refreshList.value >= 0
                  ? FutureBuilder(
                      future: controller.dbController.readHealthRecords(),
                      builder:
                          (
                            BuildContext context,
                            AsyncSnapshot<List<HealthRecord>> snapshot,
                          ) {
                            if (snapshot.hasData) {
                              return ListView.builder(
                                itemCount: snapshot.data?.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return GestureDetector(
                                    onTap: () {
                                      controller.dateController.text =
                                          snapshot.data![index].date;
                                      controller.stepsWalkedController.text =
                                          snapshot.data![index].steps
                                              .toString();
                                      controller.caloriesBurnedController.text =
                                          snapshot.data![index].calories
                                              .toString();
                                      controller.waterIntakeController.text =
                                          snapshot.data![index].water
                                              .toString();
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return AlertDialog(
                                            title: const Text(
                                              'View Health Record',
                                            ),
                                            content: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                // date
                                                textCard(
                                                  'Recorded date,',
                                                  'Enter record date here',
                                                  controller.dateController,
                                                  null,
                                                  true,
                                                  Theme.of(
                                                    context,
                                                  ).colorScheme.primary,
                                                  Icons.calendar_today,
                                                ),
                                                SizedBox(height: 10),

                                                // steps
                                                textCard(
                                                  'Steps walked,',
                                                  'Enter your total step count for today',
                                                  controller
                                                      .stepsWalkedController,
                                                  null,
                                                  true,
                                                  Colors.black,
                                                  Icons.directions_run_rounded,
                                                ),
                                                SizedBox(height: 10),

                                                // calories
                                                textCard(
                                                  'Calories burned,',
                                                  'Enter your burned calorie count here',
                                                  controller
                                                      .caloriesBurnedController,
                                                  null,
                                                  true,
                                                  Colors.red,
                                                  Icons.fitness_center_rounded,
                                                ),
                                                SizedBox(height: 10),

                                                // water
                                                textCard(
                                                  'Water intake (ml),',
                                                  'Enter your water intake amount here',
                                                  controller
                                                      .waterIntakeController,
                                                  null,
                                                  true,
                                                  Colors.blue,
                                                  Icons.water_drop_rounded,
                                                ),
                                              ],
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () {
                                                  Navigator.of(context).pop();
                                                },
                                                child: const Text('Cancel'),
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    },
                                    child: Card(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          children: [
                                            Text(
                                              snapshot.data![index].date,
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Icon(
                                                            Icons
                                                                .directions_run_rounded,
                                                            color: Colors.black,
                                                          ),
                                                          SizedBox(width: 5),
                                                          Text(
                                                            "${snapshot.data![index].steps.toString()} Steps walked",
                                                          ),
                                                        ],
                                                      ),
                                                      SizedBox(height: 5),
                                                      Row(
                                                        children: [
                                                          Icon(
                                                            Icons
                                                                .fitness_center_rounded,
                                                            color: Colors.red,
                                                          ),
                                                          SizedBox(width: 5),
                                                          Text(
                                                            "${snapshot.data![index].calories.toString()} Calories burned",
                                                          ),
                                                        ],
                                                      ),
                                                      SizedBox(height: 5),
                                                      Row(
                                                        children: [
                                                          Icon(
                                                            Icons
                                                                .water_drop_rounded,
                                                            color: Colors.blue,
                                                          ),
                                                          SizedBox(width: 5),
                                                          Text(
                                                            "${snapshot.data![index].water.toString()} ml Water intake",
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    IconButton(
                                                      onPressed: () async {
                                                        controller
                                                            .dateController
                                                            .text = snapshot
                                                            .data![index]
                                                            .date;
                                                        controller
                                                            .stepsWalkedController
                                                            .text = snapshot
                                                            .data![index]
                                                            .steps
                                                            .toString();
                                                        controller
                                                            .caloriesBurnedController
                                                            .text = snapshot
                                                            .data![index]
                                                            .calories
                                                            .toString();
                                                        controller
                                                            .waterIntakeController
                                                            .text = snapshot
                                                            .data![index]
                                                            .water
                                                            .toString();
                                                        showDialog(
                                                          context: context,
                                                          builder: (context) {
                                                            return AlertDialog(
                                                              title: const Text(
                                                                'Edit Health Record',
                                                              ),
                                                              content: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                children: [
                                                                  // date
                                                                  textCard(
                                                                    'Recorded date,',
                                                                    'Enter record date here',
                                                                    controller
                                                                        .dateController,
                                                                    () async {
                                                                      DateTime?
                                                                      pickedDate = await showDatePicker(
                                                                        context:
                                                                            context,
                                                                        initialDate:
                                                                            DateTime.now(),
                                                                        firstDate:
                                                                            DateTime(
                                                                              1950,
                                                                            ),
                                                                        lastDate:
                                                                            DateTime(
                                                                              2100,
                                                                            ),
                                                                      );

                                                                      if (pickedDate !=
                                                                          null) {
                                                                        String
                                                                        formattedDate =
                                                                            DateFormat(
                                                                              'yyyy-MM-dd',
                                                                            ).format(
                                                                              pickedDate,
                                                                            );
                                                                        controller.dateController.text =
                                                                            formattedDate;
                                                                      }
                                                                    },
                                                                    true,
                                                                    Theme.of(
                                                                          context,
                                                                        )
                                                                        .colorScheme
                                                                        .primary,
                                                                    Icons
                                                                        .calendar_today,
                                                                  ),
                                                                  SizedBox(
                                                                    height: 10,
                                                                  ),

                                                                  // steps
                                                                  textCard(
                                                                    'Steps walked,',
                                                                    'Enter your total step count for today',
                                                                    controller
                                                                        .stepsWalkedController,
                                                                    null,
                                                                    false,
                                                                    Colors
                                                                        .black,
                                                                    Icons
                                                                        .directions_run_rounded,
                                                                  ),
                                                                  SizedBox(
                                                                    height: 10,
                                                                  ),

                                                                  // calories
                                                                  textCard(
                                                                    'Calories burned,',
                                                                    'Enter your burned calorie count here',
                                                                    controller
                                                                        .caloriesBurnedController,
                                                                    null,
                                                                    false,
                                                                    Colors.red,
                                                                    Icons
                                                                        .fitness_center_rounded,
                                                                  ),
                                                                  SizedBox(
                                                                    height: 10,
                                                                  ),

                                                                  // water
                                                                  textCard(
                                                                    'Water intake (ml),',
                                                                    'Enter your water intake amount here',
                                                                    controller
                                                                        .waterIntakeController,
                                                                    null,
                                                                    false,
                                                                    Colors.blue,
                                                                    Icons
                                                                        .water_drop_rounded,
                                                                  ),
                                                                ],
                                                              ),
                                                              actions: [
                                                                TextButton(
                                                                  onPressed: () {
                                                                    Navigator.of(
                                                                      context,
                                                                    ).pop();
                                                                  },
                                                                  child:
                                                                      const Text(
                                                                        'Cancel',
                                                                      ),
                                                                ),
                                                                TextButton(
                                                                  onPressed: () {
                                                                    controller.updateHealthRecord(
                                                                      snapshot
                                                                          .data![index]
                                                                          .id!,
                                                                    );
                                                                  },
                                                                  child:
                                                                      const Text(
                                                                        'Update',
                                                                      ),
                                                                ),
                                                              ],
                                                            );
                                                          },
                                                        );
                                                      },
                                                      icon: const Icon(
                                                        Icons.edit,
                                                        color: Colors.green,
                                                        size: 20,
                                                      ),
                                                    ),
                                                    IconButton(
                                                      onPressed: () async {
                                                        showDialog(
                                                          barrierDismissible:
                                                              false,
                                                          context: context,
                                                          builder: (BuildContext context) {
                                                            return AlertDialog(
                                                              content: Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                children: [
                                                                  Text(
                                                                    'Are you sure you want to delete this health record?',
                                                                    style: TextStyle(
                                                                      fontSize:
                                                                          18,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              actions: [
                                                                TextButton(
                                                                  onPressed: () {
                                                                    Navigator.of(
                                                                      context,
                                                                    ).pop();
                                                                  },
                                                                  child:
                                                                      const Text(
                                                                        "NO",
                                                                      ),
                                                                ),
                                                                TextButton(
                                                                  onPressed: () async {
                                                                    Navigator.of(
                                                                      context,
                                                                    ).pop();
                                                                    controller.deleteRecord(
                                                                      snapshot
                                                                          .data![index]
                                                                          .id!,
                                                                    );
                                                                  },
                                                                  child:
                                                                      const Text(
                                                                        "YES",
                                                                      ),
                                                                ),
                                                              ],
                                                            );
                                                          },
                                                        );
                                                      },
                                                      icon: const Icon(
                                                        Icons.delete,
                                                        color: Colors.red,
                                                        size: 20,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            }
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          },
                    )
                  : SizedBox(),
            ),
          ),
        ],
      ),
    );
  }
}
