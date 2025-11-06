import 'package:get/get.dart';

import 'practice_third_logic.dart';

class PracticeThirdBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PracticeThirdLogic());
  }
}