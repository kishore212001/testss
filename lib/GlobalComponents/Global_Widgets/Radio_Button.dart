import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class GlobalRadioButton extends StatelessWidget {
  final String labelText;
  final String selectedValue;
  final List<String> options;
  final ValueChanged<String?> onChanged;
  final bool isReadOnly;

  const GlobalRadioButton({
    super.key,
    required this.labelText,
    required this.selectedValue,
    required this.options,
    required this.onChanged,
    this.isReadOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labelText,
          style: const TextStyle(fontSize: 16),
        ),
        SizedBox(height: 1.h),
        Row(
          children: options.map((option) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Radio<String>(
                  value: option,
                  groupValue: selectedValue,
                  onChanged: isReadOnly ? null : onChanged,
                  activeColor: Colors.orange,
                ),
                Text(
                  option,
                  style: TextStyle(fontSize: 14.sp),
                ),
                SizedBox(width: 4.w),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }
}
