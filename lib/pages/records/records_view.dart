import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../main.dart';
import 'records_logic.dart';

class RecordsPage extends GetView<RecordsLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Records'),
      ),
      body: SafeArea(child: Obx(() {
        return controller.list.isEmpty
            ? const Center(
                child: Text('No data'),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(15),
                itemCount: controller.list.length,
                itemBuilder: (_, index) {
                  final entity = controller.list[index];
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    child: <Widget>[
                      <Widget>[
                        Expanded(
                            child: Text(
                          practiceTitles[entity.type],
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        )),
                        const SizedBox(
                          width: 10,
                        ),
                        Text(
                          entity.createdTimeStr,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ].toRow(),
                      Divider(
                        height: 20,
                        color: Colors.grey[300],
                      ),
                      <Widget>[
                        <Widget>[
                          Text(
                            entity.usedTimeStr,
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: primaryColor),
                          ),
                          const Text(
                            'Time',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          )
                        ].toColumn(),
                        <Widget>[
                          Text(
                            entity.speed,
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: primaryColor),
                          ),
                          const Text(
                            'Speed',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          )
                        ].toColumn(),
                        <Widget>[
                          Text(
                            entity.progress,
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: primaryColor),
                          ),
                          const Text(
                            'Progress',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          )
                        ].toColumn(),
                        <Widget>[
                          Text(
                            entity.accuracy,
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: primaryColor),
                          ),
                          const Text(
                            'Accuracy',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          )
                        ].toColumn()
                      ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
                    ].toColumn(),
                  )
                      .decorated(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10))
                      .marginOnly(bottom: 10);
                });
      })),
    );
  }
}
