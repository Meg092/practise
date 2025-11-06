import 'package:get/get.dart';

import 'practice_second_logic.dart';

class PracticeSecondBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PracticeSecondLogic());
  }
}