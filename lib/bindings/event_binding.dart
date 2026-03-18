import 'package:get/get.dart';
import '../controllers/event_controller.dart';
import '../data/services/firestore_service.dart';

class EventBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FirestoreService());
    Get.lazyPut(() => EventController());
  }
}