import 'package:get/get.dart';

import 'ranks_logic.dart';

class RanksBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RanksLogic());
  }
}