import 'package:get/get.dart';

class BankController extends GetxController {
  var bankName = ''.obs;
  var stateName = ''.obs;
  var districtName = ''.obs;

  void setBankName(String name) {
    bankName.value = name;
  }

  void setStateName(String name2) {
    stateName.value = name2;
  }

  void setDistrictName(String name3) {
    districtName.value = name3;
  }
}
