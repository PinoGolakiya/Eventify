import 'package:eventify/core/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../data/models/event_model.dart';
import '../data/services/firestore_service.dart';

class CreateEventController extends GetxController {
  final FirestoreService _service = FirestoreService();

  final title = TextEditingController();
  final date = TextEditingController();
  final location = TextEditingController();
  final seats = TextEditingController();
  final desc = TextEditingController();

  var isLoading = false.obs;

  /// Date Picker
  Future<void> pickDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      String formattedDate = DateFormat('MMMM d, yyyy').format(picked);
      date.text = formattedDate;
    }
  }

  /// Create Event
  Future<void> createEvent() async {
    if (title.text.isEmpty ||
        date.text.isEmpty ||
        location.text.isEmpty ||
        seats.text.isEmpty) {
      Get.snackbar(AppStrings.error, AppStrings.pleaseFill);
      return;
    }

    isLoading.value = true;

    try {
      final totalSeats = int.parse(seats.text);

      final event = EventModel(
        title: title.text.trim(),
        date: date.text.trim(),
        location: location.text.trim(),
        totalSeats: totalSeats,
        availableSeats: totalSeats,
        description: desc.text.trim(),
      );

      await _service.createEvent(event);

      Get.back();
      Get.snackbar(AppStrings.success, AppStrings.eventCreated);
    } catch (e) {
      Get.snackbar(AppStrings.error, e.toString());
    }

    isLoading.value = false;
  }

  @override
  void onClose() {
    title.dispose();
    date.dispose();
    location.dispose();
    seats.dispose();
    desc.dispose();
    super.onClose();
  }
}