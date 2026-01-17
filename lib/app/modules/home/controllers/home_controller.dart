import 'package:get/get.dart';

class HomeController extends GetxController {
  // Observable variables
  final counter = 0.obs;
  final isLoading = false.obs;




  // Business logic methods
  void increment() {
    counter.value++;
  }

  void decrement() {
    if (counter.value > 0) {
      counter.value--;
    }
  }

  void reset() {
    counter.value = 0;
  }
}
