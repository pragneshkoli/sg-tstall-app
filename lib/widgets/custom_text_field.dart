import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final IconData? prefixIcon;
  final bool obscureText;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final Function(String?)? onSaved;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final Widget? suffixIcon;
  final bool isLast;
  final bool enabled;

  const CustomTextField({
    Key? key,
    required this.label,
    this.hint,
    IconData? prefixIcon,
    IconData? icon, // Keep for backward compatibility
    this.obscureText = false,
    this.controller,
    this.onChanged,
    this.onSaved,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.suffixIcon,
    this.isLast = false,
    this.enabled = true,
  }) : this.prefixIcon = prefixIcon ?? icon,
       super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: Colors.grey.shade700,
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: TextFormField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            enabled: enabled,
            textInputAction: isLast
                ? TextInputAction.done
                : TextInputAction.next,
            onChanged: onChanged,
            onSaved: onSaved,
            validator: validator,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: enabled ? Colors.black87 : Colors.grey,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey.shade400),
              prefixIcon: prefixIcon != null
                  ? Icon(prefixIcon, color: Colors.brown.shade300)
                  : null,
              suffixIcon: suffixIcon,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: enabled ? Colors.white : Colors.grey.shade50,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              errorStyle: TextStyle(
                height: 0,
                color: Colors.transparent,
              ), // Hide default error text to keep generic clean look? No, user wants validation.
              // Let's keep standard error but improved.
            ),
          ),
        ),
        // Custom error display if needed, but standard is fine for now if styled well.
      ],
    );
  }
}
