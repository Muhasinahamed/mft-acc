import 'package:flutter/material.dart';

class CtaButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const CtaButton({super.key, required this.label, required this.onPressed});
  @override
  Widget build(BuildContext context) =>
      ElevatedButton(onPressed: onPressed, child: Text(label));
}
