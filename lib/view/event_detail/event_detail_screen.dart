import 'package:eventify/core/app_colors.dart';
import 'package:eventify/core/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/event_controller.dart';
import '../../data/models/event_model.dart';
import '../../routes/app_routes.dart';

class EventDetailScreen extends StatelessWidget {
  EventDetailScreen({super.key});

  final controller = Get.find<EventController>();

  @override
  Widget build(BuildContext context) {
    final EventModel event = Get.arguments;

    return PopScope(
     canPop: true,
      onPopInvoked: (didPop) {
        if (didPop) {
          controller.bookedEventId.value = "";
        }
      },
      child: SafeArea(
        top: false,
        bottom: false,
        child: Scaffold(
          backgroundColor: Colors.grey.shade100,
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            foregroundColor: AppColors.black,
          ),
          body: Obx(() {
            final updatedEvent =
                controller.events.firstWhere((e) => e.id == event.id);

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      color: Colors.grey.withOpacity(0.1),
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "🎉 ${updatedEvent.title}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    ///  Seats Info Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                fontSize: 15,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                              children: [
                                const TextSpan(text: "${AppStrings.totalSeats}: "),
                                TextSpan(
                                  text: "${updatedEvent.totalSeats}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Divider(color: AppColors.borderGrey),
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                fontSize: 15,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                              children: [
                                const TextSpan(
                                    text: "${AppStrings.availableScreen} "),
                                TextSpan(
                                  text: "${updatedEvent.availableSeats}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (controller.bookedEventId.value == updatedEvent.id)
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(height: 30),

                            /// ✔ Circle Icon
                            Container(
                              height: 65,
                              width: 65,
                              decoration: const BoxDecoration(
                                color: AppColors.buttonColor,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check_rounded,
                                color: AppColors.white,
                                size: 40,
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              AppStrings.seatReserved,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 50),

                    ///  Book Button
                    Obx(() => SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.buttonColor,
                              disabledBackgroundColor: AppColors.borderGrey,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: () {
                              if (controller.isBooking.value ||
                                  updatedEvent.availableSeats == 0) {
                                Get.back();
                              }

                              if (controller.bookedEventId.value ==
                                  updatedEvent.id) {
                                Get.offAllNamed(AppRoutes.eventList);
                                controller.bookedEventId.value = "";
                              } else {
                                controller.bookSeat(updatedEvent.id!);
                              }
                            },
                            child: controller.isBooking.value
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: AppColors.white,
                                    ),
                                  )
                                : Text(
                                    updatedEvent.availableSeats == 0
                                        ? AppStrings.soldOut
                                        : controller.bookedEventId.value ==
                                                updatedEvent.id
                                            ? AppStrings.goEvents
                                            : AppStrings.bookSeat,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.white,
                                    ),
                                  ),
                          ),
                        )),

                    const SizedBox(height: 25),
                    if (updatedEvent.description.isNotEmpty &&
                        controller.bookedEventId.value != updatedEvent.id)

                      ///  About Section
                      const Text(
                        AppStrings.aboutEvent,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    const SizedBox(height: 10),
                    if (updatedEvent.description.isNotEmpty &&
                        controller.bookedEventId.value != updatedEvent.id)
                      Text(
                        updatedEvent.description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.black,
                          height: 1.5,
                        ),
                      ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
