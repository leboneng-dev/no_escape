import 'package:flutter/material.dart';

class MyTextfield extends StatefulWidget {
  
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;

  const MyTextfield({
    super.key,
    required this.controller,
    required this.hintText,
    required this.obscureText,
  });

  @override
  State<MyTextfield> createState() => _MyTextfieldState();
}

class _MyTextfieldState extends State<MyTextfield> {
  bool _isHidden = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return TextField(
      controller: widget.controller,
      obscureText: widget.obscureText ? _isHidden : false,
      style: TextStyle(color: colorScheme.primary, fontSize: 16),
      decoration: InputDecoration(
        labelText: widget.hintText,
        labelStyle: TextStyle(color: colorScheme.secondary),
        floatingLabelStyle: const TextStyle(color: Color(0xFF1A73E8)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        
        // PayPal Grey background
        fillColor: colorScheme.surface,
        filled: true,

        // Standard border
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF171719) // Your custom dark border
                : Colors.grey.shade300,    // Your custom light border
          ),
          borderRadius: BorderRadius.circular(12),
        ),

        // Blue border when clicked (PayPal Style)
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Color(0xFF0070E0), width: 2),
          borderRadius: BorderRadius.circular(12),
        ),

        // Eye icon for passwords
        suffixIcon: widget.obscureText
            ? IconButton(
                icon: Icon(
                  _isHidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  color: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF171719) // Your custom dark border
                : Colors.grey.shade300,
                ),
                onPressed: () => setState(() => _isHidden = !_isHidden),
              )
            : null,
      ),
    );
  }
}