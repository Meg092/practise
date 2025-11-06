import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:typing_practice/main.dart';
import 'practice_details_logic.dart';

class PracticeDetailsPage extends GetView<PracticeDetailsLogic> {
  Widget _buildStatItem(String label, String value) {
    return <Widget>[
      Text(
        value,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: primaryColor,
        ),
      ),
      const SizedBox(height: 4),
      Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[600],
        ),
      )
    ].toColumn();
  }

  Widget _buildStatsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildStatItem('Time', controller.elapsedTime),
        _buildStatItem(
            'Speed', '${controller.speed.toStringAsFixed(0)}Words/Minutes'),
        _buildStatItem(
            'Progress', '${(controller.progress * 100).toStringAsFixed(0)}%'),
        _buildStatItem(
            'Accuracy', '${(controller.accuracy * 100).toStringAsFixed(0)}%'),
      ],
    );
  }

  List<TextSpan> _buildColoredTextSpans(String text, List<bool> correctness) {
    if (text.isEmpty) return [const TextSpan(text: '')];

    List<TextSpan> spans = [];

    for (int i = 0; i < text.length; i++) {
      spans.add(TextSpan(
        text: text[i],
        style: TextStyle(
          color: correctness[i] ? primaryColor : Colors.red,
          fontSize: 16,
          fontWeight: FontWeight.normal,
          backgroundColor:
              correctness[i] ? Colors.transparent : Colors.red.withOpacity(0.1),
        ),
      ));
    }

    return spans;
  }

  Widget _buildInputField(int index) {
    final hasInput = controller.inputControllers[index].text.isNotEmpty;
    final inputText = controller.inputControllers[index].text;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          child: Stack(
            children: [
              TextField(
                controller: controller.inputControllers[index],
                focusNode: controller.focusNodes[index],
                decoration: const InputDecoration(
                  hintText: 'Please input...',
                  hintStyle: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 0, vertical: 12),
                ),
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.transparent,
                ),
              ),
              if (hasInput)
                Positioned.fill(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 0, vertical: 12),
                    child: RichText(
                      text: TextSpan(
                        children: _buildColoredTextSpans(
                            inputText, controller.characterCorrectness[index]),
                        style: TextStyle(fontSize: 16, color: primaryColor),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWordItem(int index) {
    final word = wordsAllList[controller.type][index];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      child: <Widget>[Text(word), _buildInputField(index)]
          .toColumn(crossAxisAlignment: CrossAxisAlignment.start),
    )
        .decorated(color: Colors.white, borderRadius: BorderRadius.circular(10))
        .marginOnly(bottom: 10);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(practiceTitles[controller.type]),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: GetBuilder<PracticeDetailsLogic>(builder: (_) {
          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: <Widget>[
              Visibility(
                  visible: controller.needToSave,
                  child: Container(
                    width: 180,
                    height: 50,
                    child: <Widget>[
                      Image.asset('assets/icon9.png'),
                      const SizedBox(
                        width: 10,
                      ),
                      Obx(() {
                        return Text(
                          controller.countdownText.value,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold),
                        );
                      })
                    ].toRow(mainAxisAlignment: MainAxisAlignment.center),
                  )
                      .decorated(
                          color: const Color(0xffff9300),
                          borderRadius: BorderRadius.circular(25))
                      .marginOnly(bottom: 15)),
              _buildStatsRow(),
              const SizedBox(
                height: 20,
              ),
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: wordsAllList[controller.type].length,
                itemBuilder: (context, index) {
                  return _buildWordItem(index);
                },
              )
            ].toColumn(),
          );
        }).marginAll(15)),
      ).decorated(
          gradient: LinearGradient(
              colors: [const Color(0xffcee3ff), bgColor],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0.0, 0.4])),
    );
  }
}
