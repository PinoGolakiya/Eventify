import 'package:eventify/core/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/create_event_controller.dart';
import '../../core/app_colors.dart';
import '../../core/utils/widgets/common_text_field.dart';

class CreateEventScreen extends StatelessWidget {
  CreateEventScreen({super.key});

  final controller = Get.put(CreateEventController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: false,
      child: GestureDetector(
        onTap: () {
          // Outer text field click remove keyboard
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back, size: 25)),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 10,right: 16,left: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(AppStrings.createEvent,style: TextStyle(color: AppColors.black,fontWeight: FontWeight.bold,fontSize: 19)),
                const SizedBox(height: 20),
                CommonTextField(
                  controller: controller.title,
                  hint: AppStrings.techEvent,
                  label: AppStrings.eventTitle,
                  icon: Icons.celebration,
                ),
                const SizedBox(height: 12),
                CommonTextField(
                  controller: controller.date,
                  hint: AppStrings.selectDate,
                  label: AppStrings.date,
                  icon: Icons.calendar_today,
                  readOnly: true,
                  onTap: () => controller.pickDate(context),
                ),
                const SizedBox(height: 12),
                CommonTextField(
                  controller: controller.location,
                  hint: AppStrings.location,
                  label: AppStrings.location,
                  icon: Icons.location_on,
                ),
                const SizedBox(height: 12),
                CommonTextField(
                  controller: controller.seats,
                  hint: AppStrings.numeric,
                  label: AppStrings.totalSeats,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                CommonTextField(
                  controller: controller.desc,
                  hint: AppStrings.description,
                  label: AppStrings.description,
                ),
                const SizedBox(height: 30),
                Obx(() => SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: controller.isLoading.value
                            ? null
                            : controller.createEvent,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.buttonColor,
                          disabledBackgroundColor: AppColors.buttonColor.withOpacity(0.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          )),
                        child: controller.isLoading.value
                            ? const CircularProgressIndicator(color: Colors.white)
                            :  const Text(AppStrings.create,style: TextStyle(color: AppColors.white)),
                      ),
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
