import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';
import 'Textform_field.dart';

class GlobalDateField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final bool required;
  final IconData? prefixIcon;
  final bool isReadOnly;

  const GlobalDateField({
    super.key,
    required this.controller,
    required this.labelText,
    this.required = false,
    this.prefixIcon = Icons.calendar_today,
    this.isReadOnly = false,
  });

  Future<void> _selectDate(BuildContext context) async {
    if (isReadOnly) return;
    
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      controller.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GlobalTextFormField(
      controller: controller,
      labelText: labelText,
      required: required,
      prefixIcon: prefixIcon,
      validator: (value) {
      if(value!.isEmpty&&required==true){
        return "Please enter $labelText";
      }
      return null;

      },
      isReadOnly: true,
      onTap: () => _selectDate(context),
    );
  }
}
