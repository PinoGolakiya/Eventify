import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../app_colors.dart';

class CommonTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String? label;
  final IconData? icon;
  final TextInputType keyboardType;
  final bool readOnly;
  final VoidCallback? onTap;

  const CommonTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.label,
    this.icon,
    this.keyboardType = TextInputType.text,
    this.readOnly = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style:  const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 6),
        ],

        TextField(
          controller: controller,
          keyboardType: keyboardType,
          readOnly: readOnly,
          onTap: onTap,
          inputFormatters: keyboardType == TextInputType.number
              ? [
            FilteringTextInputFormatter.digitsOnly,
          ]
              : null,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppColors.hintGrey),

            prefixIcon: icon != null
                ? Icon(
              icon,
              color: AppColors.hintGrey,
              size: 20,
            )
                : null,

            fillColor: AppColors.white,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.borderGrey,
                width: 1,
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:  const BorderSide(
                color: AppColors.buttonColor,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}