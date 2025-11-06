import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../main.dart';
import 'practice_third_logic.dart';

class PracticeThirdPage extends GetView<PracticeThirdLogic> {
  Widget _item(int index) {
    final titles = [
      'English Word Challenge',
      'English Composition Challenge',
      'English Article Challenge',
    ];
    final subTitles = ['5-minute challenge', 'history record', 'ranking list'];
    return <Widget>[
      Text(
        titles[index],
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      const SizedBox(
        height: 10,
      ),
      SizedBox(
        height: 104,
        child: <Widget>[
          Expanded(
              child: Container(
            child: <Widget>[
              Image.asset('assets/icon5.png'),
              Text(subTitles[0],textAlign: TextAlign.center,)
            ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
          )
                  .decorated(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10))
                  .gestures(onTap: () {
                Get.toNamed('/practiceDetails',arguments: index,parameters: {'challenge':'1'});
              })),
          const SizedBox(
            width: 10,
          ),
          Expanded(
              child: Container(
                child: <Widget>[
                  Image.asset('assets/icon6.png'),
                  Text(subTitles[1],textAlign: TextAlign.center,)
                ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
              )
                  .decorated(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10))
                  .gestures(onTap: () {
                    Get.toNamed('/records',arguments: index);
              })),
          const SizedBox(
            width: 10,
          ),
          Expanded(
              child: Container(
                child: <Widget>[
                  Image.asset('assets/icon7.png'),
                  Text(subTitles[2],textAlign: TextAlign.center,)
                ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
              )
                  .decorated(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10))
                  .gestures(onTap: () {
                    Get.toNamed('/ranks',arguments: index);
              }))
        ].toRow(),
      )
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start);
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
              Image.asset('assets/icon8.png'),
              const SizedBox(
                width: 10,
              ),
              const Text(
                'Challenge',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              )
            ].toRow(),
            const SizedBox(
              height: 30,
            ),
            _item(0),
            const SizedBox(
              height: 15,
            ),
            _item(1),
            const SizedBox(
              height: 15,
            ),
            _item(2)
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
