import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:typing_practice/pages/practice_first/practice_first_view.dart';import '../../main.dart';


import 'practice_second_logic.dart';

class PracticeSecondPage extends GetView<PracticeSecondLogic> {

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
                  Image.asset('assets/icon4.png'),
                  const SizedBox(
                    width: 10,
                  ),
                  const Text(
                    'Practice',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  )
                ].toRow(),
                const SizedBox(
                  height: 15,
                ),
                bottomItem(0),
                bottomItem(1),
                bottomItem(2),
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
