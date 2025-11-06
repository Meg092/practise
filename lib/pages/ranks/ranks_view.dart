import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../main.dart';
import 'ranks_logic.dart';

class RanksPage extends GetView<RanksLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Ranks'),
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
                    height: 50,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: <Widget>[
                      Text(
                        '${index + 1}',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        entity.usedTimeStr,
                        style: TextStyle(
                            color: primaryColor,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                          child: Text(
                        practiceTitles[entity.type],
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ))
                    ].toRow(),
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
