import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../controllers/visits_controller.dart';
import '../data/visit_repository.dart';

class VisitsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(VisitRepository(GetStorage()));
    Get.put(VisitsController(Get.find()));
  }
}
