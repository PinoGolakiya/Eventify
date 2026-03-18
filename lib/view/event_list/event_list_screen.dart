import 'package:eventify/core/app_colors.dart';
import 'package:eventify/core/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/event_controller.dart';
import '../../routes/app_routes.dart';

class EventListScreen extends StatelessWidget {
  EventListScreen({super.key});

  final EventController controller = Get.find<EventController>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: false,
      child: Scaffold(
        appBar: AppBar(
            titleSpacing: 20,
            title: const Text(AppStrings.events,
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold))),
        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.events.isEmpty) {
            return const Center(
                child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.event_busy,
                  size: 80,
                  color: AppColors.hintGrey,
                ),
                SizedBox(height: 5),
                Text(AppStrings.noEvent),
              ],
            ));
          }

          return ListView.builder(
            padding: const EdgeInsets.only(left: 20,right: 20),
            itemCount: controller.events.length,
            itemBuilder: (_, i) {
              final e = controller.events[i];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                color: AppColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  title: Text(
                    e.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 7),
                      Text("📅 ${e.date}"),
                      const SizedBox(height: 7),
                      Text("🧭 ${e.location}"),
                      const SizedBox(height: 10),
                      Text(
                        "${AppStrings.seatsAvailable} ${e.availableSeats}",
                        style: const TextStyle(color: AppColors.buttonColor),
                      ),
                    ],
                  ),
                  onTap: () {
                    Get.toNamed(
                      AppRoutes.eventDetail,
                      arguments: e,
                    );
                  },
                ),
              );
            },
          );
        }),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.toNamed(AppRoutes.createEvent);
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
