import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:typing_practice/main.dart';

import 'practice_first_logic.dart';

class PracticeFirstPage extends GetView<PracticeFirstLogic> {
  Widget _centerItem(int index) {
    final titles = ["Handwriting practice", "Vowel sound practice"];
    return Expanded(
        child: Container(
      height: 77,
      child: <Widget>[
        Image.asset(
          'assets/icon${index + 1}.png',
          fit: BoxFit.cover,
        ),
        // Expanded(
        //     child: Text(
        //   titles[index],
        //   textAlign: TextAlign.center,
        //   style: const TextStyle(color: Colors.white),
        // ))
      ].toRow(mainAxisAlignment: MainAxisAlignment.center),
    ).decorated(
            borderRadius: BorderRadius.circular(10),
            color: index == 0
                ? const Color(0xff04cd96)
                : const Color(0xfffe9446)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: <Widget>[
        const SizedBox(
          width: double.infinity,
          height: double.infinity,
        ),
        Image.asset(
          'assets/bg.png',
          fit: BoxFit.fitWidth,
          width: double.infinity,
        ),
        SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: SafeArea(
              child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: <Widget>[
              const SizedBox(
                height: 60,
              ),
              const Text(
                'Typing practice',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                'Improve the typing skills on mobile phones',
              ),
              const SizedBox(
                height: 40,
              ),
              // <Widget>[
              //   _centerItem(0),
              //   const SizedBox(
              //     width: 10,
              //   ),
              //   _centerItem(1)
              // ].toRow(),
              const SizedBox(
                height: 80,
              ),
              <Widget>[
                Image.asset(
                  'assets/icon3.png',
                  fit: BoxFit.cover,
                ),
                const SizedBox(
                  width: 10,
                ),
                const Text(
                  'Practice game',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                )
              ].toRow(),
              const SizedBox(
                height: 20,
              ),
              bottomItem(0),
              bottomItem(1),
              bottomItem(2)
            ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
          ).marginSymmetric(horizontal: 15)),
        )
      ].toStack(),
    );
  }
}

Widget bottomItem(int index) {
  return Container(
    height: 50,
    padding: const EdgeInsets.symmetric(horizontal: 15),
    child: <Widget>[
      Container(
        width: 10,
        height: 10,
      ).decorated(color: primaryColor, borderRadius: BorderRadius.circular(5)),
      const SizedBox(
        width: 10,
      ),
      Expanded(
          child: Text(
        practiceTitles[index],
        style: const TextStyle(fontWeight: FontWeight.bold),
      )),
      Image.asset('assets/icon0.png')
    ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
  )
      .decorated(borderRadius: BorderRadius.circular(10), color: Colors.white)
      .marginOnly(bottom: 10)
      .gestures(onTap: () {
    Get.toNamed('/practiceDetails', arguments: index);
  });
}
