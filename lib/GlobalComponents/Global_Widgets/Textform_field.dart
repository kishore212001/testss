import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class GlobalTextFormField extends StatefulWidget {
  final TextEditingController controller;
  final String labelText;
  final TextInputType? textInputType;
  final int? maxLines;
  final int? maxLength;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool isReadOnly;
  final bool required;
  final VoidCallback? onTap;
  final String? Function(String?)? validator;

  const GlobalTextFormField({
    super.key,
    required this.controller,
    required this.labelText,
    this.textInputType,
    this.maxLines,
    this.maxLength,
    this.required = false,
    this.prefixIcon,
    this.suffixIcon,
    this.isReadOnly = false,
    this.onTap,
    this.validator,
  });

  @override
  State<GlobalTextFormField> createState() => _GlobalTextFormFieldState();
}

class _GlobalTextFormFieldState extends State<GlobalTextFormField> {
  bool _obscureText = true;

  String? _internalValidator(String? value) {
    if (widget.required) {
      if (value == null || value.trim().isEmpty) {
        return "Please enter ${widget.labelText}";
      }
    }

    if (widget.textInputType == TextInputType.phone) {
      if (value != null && value.isNotEmpty && value.length != 10) {
        return "Phone number must be exactly 10 digits";
      }
    }

    if (widget.textInputType == TextInputType.emailAddress) {
      final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
      if (value != null && value.isNotEmpty && !emailRegExp.hasMatch(value)) {
        return "Please enter a valid email address";
      }
    }

    if (widget.validator != null) {
      return widget.validator!(value);
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              widget.labelText,
              style: const TextStyle(fontSize: 16),
            ),
            if (widget.required)
              const Text(
                "*",
                style: TextStyle(color: Colors.red, fontSize: 16),
              )
          ],
        ),
        SizedBox(
          height: 2.h,
        ),
        TextFormField(
          controller: widget.controller,
          readOnly: widget.isReadOnly,
          onTap: widget.onTap,
          obscureText: widget.textInputType == TextInputType.visiblePassword ? _obscureText : false,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          keyboardType: widget.textInputType ?? TextInputType.text,
          maxLines: widget.maxLines ?? 1,
          maxLength: widget.maxLength,
          decoration: InputDecoration(
            counterText: "",
            hintText: "Enter your ${widget.labelText}",
            prefixIcon:
                widget.prefixIcon != null ? Icon(widget.prefixIcon) : null,
            suffixIcon: widget.textInputType == TextInputType.visiblePassword
                ? IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                  )
                : widget.suffixIcon,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Colors.black,
                width: 1.5,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Colors.black,
                width: 1.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Colors.black,
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Colors.red,
                width: 1.5,
              ),
            ),
          ),
          validator: _internalValidator,
        ),
      ],
    );
  }
}
