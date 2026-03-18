import 'package:eventify/core/app_strings.dart';
import 'package:get/get.dart';
import '../data/models/event_model.dart';
import '../data/services/firestore_service.dart';

class EventController extends GetxController {
  final FirestoreService _service = FirestoreService();

  var events = <EventModel>[].obs;
  var isLoading = true.obs;
  var isBooking = false.obs;
  var bookedEventId = ''.obs;
  @override
  void onInit() {
    super.onInit();
    listenEvents();
  }

  /// REALTIME LISTENER
  void listenEvents() {
    _service.getEventsStream().listen((eventList) {
      events.value = eventList;
      isLoading.value = false;
    });
  }

  ///  BOOK SEAT HANDLER
  Future<void> bookSeat(String eventId) async {
    if (isBooking.value) return;

    isBooking.value = true;
    try {
      final success = await _service.bookSeat(eventId);

      if (success) {
        bookedEventId.value = eventId;
        Get.snackbar(AppStrings.success, AppStrings.seatBooked);
      } else {
        Get.snackbar(AppStrings.error, AppStrings.noSeat);
      }
    } catch (e) {
      Get.snackbar(AppStrings.error, e.toString());
    }
    isBooking.value = false;
  }
}