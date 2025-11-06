import 'package:get/get.dart';

import 'practice_details_logic.dart';

class PracticeDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PracticeDetailsLogic());
  }
}