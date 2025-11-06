import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:typing_practice/db_practice/db_practice.dart';
import 'package:typing_practice/db_practice/practice_entity.dart';
import 'package:typing_practice/main.dart';

class PracticeDetailsLogic extends GetxController {

  DBPractice dbPractice = Get.find<DBPractice>();

  int type = Get.arguments;
  bool needToSave = false;

  List<TextEditingController> inputControllers = [];
  List<bool> correctAnswers = [];
  List<List<bool>> characterCorrectness = [];
  int startTime = 0;
  int totalInputCharacters = 0;
  Timer? timer;
  Timer? countdownTimer;
  int countdown = 5*60;
  var countdownText = '05:00'.obs;
  String elapsedTime = '00:00:00';
  List<FocusNode> focusNodes = [];

  double get progress {
    final completedCount = correctAnswers
        .where((isCorrect) => isCorrect)
        .length;
    return wordsAllList[type].isEmpty ? 0.0 : completedCount /
        wordsAllList[type].length;
  }

  double get accuracy {
    final completedCount = correctAnswers
        .where((isCorrect) => isCorrect)
        .length;
    final totalAttempted = correctAnswers
        .where((isCorrect) =>
    isCorrect ||
        inputControllers.any((controller) => controller.text.isNotEmpty))
        .length;

    if (totalAttempted == 0) return 0.0;
    return completedCount / totalAttempted;
  }

  double get speed {
    final minutes = _getElapsedMinutes();
    if (minutes == 0) return 0.0;
    return totalInputCharacters / minutes;
  }

  void _checkInputRealTime(int index) async {
    final input = inputControllers[index].text;
    final word = wordsAllList[type][index];

    characterCorrectness[index] = List.filled(input.length, false);

    for (int i = 0; i < input.length; i++) {
      if (i < word.length) {
        characterCorrectness[index][i] =
            input[i].toLowerCase() == word[i].toLowerCase();
      } else {
        characterCorrectness[index][i] = false;
      }
    }

    if (input.isNotEmpty &&
        input.length == word.length &&
        _isInputCompletelyCorrect(index)) {
      _markAsCorrect(index);
    }
    update();
    if (progress == 1 && needToSave && accuracy == 1) {
      Fluttertoast.showToast(msg: 'You have completed the challenge');
      await addData();
      Get.back();
    }
  }

  bool _isInputCompletelyCorrect(int index) {
    final input = inputControllers[index].text;
    final word = wordsAllList[type][index];

    if (input.length != word.length) return false;

    for (int i = 0; i < input.length; i++) {
      if (input[i].toLowerCase() != word[i].toLowerCase()) {
        return false;
      }
    }
    return true;
  }

  void _markAsCorrect(int index) {
    if (!correctAnswers[index]) {
      correctAnswers[index] = true;
      totalInputCharacters += inputControllers[index].text.length;
      update();
    }
  }

  void checkAnswer(int index) {
    if (inputControllers[index].text
        .trim()
        .isEmpty) return;

    final isCorrect = _isInputCompletelyCorrect(index);
    if (isCorrect) {
      _markAsCorrect(index);
    } else {
      totalInputCharacters += inputControllers[index].text
          .trim()
          .length;
      update();
    }
  }

  void _startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      elapsedTime = _formatTime(DateTime
          .now()
          .millisecondsSinceEpoch - startTime);
      update();
    });
  }

  void _startCountdownTimer() {
    countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      countdown --;
      final minutes = (countdown / 60).floor();
      final seconds = (countdown % 60).floor();
      countdownText.value =
      '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(
          2, '0')}';
      if (countdown <= 0) {
        countdownTimer?.cancel();
        if (needToSave) {
          addData();
        }
        Get.back();
      }
    });
  }

  String _formatTime(int milliseconds) {
    final seconds = (milliseconds / 1000).floor();
    final hours = (seconds / 3600).floor();
    final minutes = ((seconds % 3600) / 60).floor();
    final remainingSeconds = seconds % 60;

    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(
        2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  double _getElapsedMinutes() {
    final elapsedSeconds = (DateTime
        .now()
        .millisecondsSinceEpoch - startTime) / 1000;
    return elapsedSeconds / 60;
  }

  addData() async {
    final usedSecond = (DateTime
        .now()
        .millisecondsSinceEpoch - startTime) ~/ 1000;
    final entity = PracticeEntity(id: 0,
        createdTime: DateTime.now(),
        type: type,
        usedSecond: usedSecond,
        speed: '${speed.toStringAsFixed(0)}Words/Minutes',
        progress: '${(progress * 100).toStringAsFixed(0)}%',
        accuracy: '${(accuracy * 100).toStringAsFixed(0)}%');
    await dbPractice.insertPractice(entity);
    Future.delayed(const Duration(seconds: 1),(){
      Fluttertoast.showToast(msg: 'Data saved');
    });
  }

  @override
  void onInit() {
    // TODO: implement onInit
    final challengeResult = Get.parameters;
    if (challengeResult.containsKey('challenge')) {
      needToSave = true;
    }
    startTime = DateTime
        .now()
        .millisecondsSinceEpoch;

    inputControllers = List.generate(
        wordsAllList[type].length, (index) => TextEditingController());
    focusNodes =
        List.generate(wordsAllList[type].length, (index) => FocusNode());
    correctAnswers = List.filled(wordsAllList[type].length, false);
    characterCorrectness =
        List.generate(wordsAllList[type].length, (index) => []);

    for (int i = 0; i < inputControllers.length; i++) {
      inputControllers[i].addListener(() => _checkInputRealTime(i));
    }

    _startTimer();
    if (needToSave) {
      _startCountdownTimer();
    }
    super.onInit();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    timer?.cancel();
    countdownTimer?.cancel();
    for (var controller in inputControllers) {
      controller.removeListener(() {});
      controller.dispose();
    }
    for (var focusNode in focusNodes) {
      focusNode.dispose();
    }
    super.onClose();
  }

}
