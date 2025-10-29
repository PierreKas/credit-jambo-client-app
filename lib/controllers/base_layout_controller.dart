import 'package:get/get.dart';

class BaseLayoutController extends GetxController {
  static var isCommunity = true.obs;
  var selectedIndex = 0.obs;

  void changeTabIndex(int index) {
    selectedIndex.value = index;
  }
}
