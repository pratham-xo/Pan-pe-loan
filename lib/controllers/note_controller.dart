import 'package:get/get.dart';

class CashCounterController extends GetxController {
  var note500 = 0.obs;
  var note200 = 0.obs;
  var note100 = 0.obs;
  var note50 = 0.obs;
  var note20 = 0.obs;
  var note10 = 0.obs;

  int get totalAmount => 
    (note500.value * 500) +
    (note200.value * 200) +
    (note100.value * 100) +
    (note50.value * 50) +
    (note20.value * 20) +
    (note10.value * 10);
}
