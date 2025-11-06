import 'package:get/get.dart';

import 'practice_fourth_logic.dart';

class PracticeFourthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PracticeFourthLogic());
  }
}