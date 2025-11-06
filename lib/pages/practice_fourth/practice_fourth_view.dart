import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:typing_practice/main.dart';

import 'practice_fourth_logic.dart';

class PracticeFourthPage extends GetView<PracticeFourthLogic> {
  Widget _item(int index, BuildContext context) {
    final titles = ['Clean all records', 'App version'];
    return Container(
      color: Colors.transparent,
      height: 40,
      child: <Widget>[
        Text(titles[index]),
        index == 0
            ? const SizedBox()
            : Obx(() {
                return Text(
                  controller.appVersion.value,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                );
              })
      ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
    ).gestures(onTap: () {
      switch (index) {
        case 0:
          controller.cleanPracticeData();
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: <Widget>[
            <Widget>[
              Icon(
                Icons.settings,
                size: 33,
                color: primaryColor,
              ),
              const SizedBox(
                width: 10,
              ),
              const Text(
                'Setting',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              )
            ].toRow(),
            const SizedBox(
              height: 15,
            ),
            Container(
              padding: const EdgeInsets.all(12),
              child: <Widget>[_item(0, context), _item(1, context)].toColumn(
                  separator: Divider(
                height: 15,
                color: Colors.grey.withOpacity(0.3),
              )),
            ).decorated(
                color: Colors.white, borderRadius: BorderRadius.circular(12))
          ].toColumn(),
        ).marginAll(15)),
      ).decorated(
          gradient: LinearGradient(
              colors: [const Color(0xffcee3ff), bgColor],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0.0, 0.4])),
    );
  }
}
