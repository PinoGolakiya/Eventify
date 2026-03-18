import 'package:eventify/view/splash/splash_screen.dart';
import 'package:get/get.dart';
import '../view/event_list/event_list_screen.dart';
import '../view/event_detail/event_detail_screen.dart';
import '../view/create_event/create_event_screen.dart';
import '../bindings/event_binding.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: AppRoutes.eventList,
      page: () => EventListScreen(),
      binding: EventBinding(),
    ),
    GetPage(
      name: AppRoutes.eventDetail,
      page: () => EventDetailScreen(),
    ),
    GetPage(
      name: AppRoutes.createEvent,
      page: () => CreateEventScreen(),
    ),
  ];
}