import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ValueInputField extends StatelessWidget {
  final Function(double) onChanged;

  const ValueInputField({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
        signed: false,
      ),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
      ],
      decoration: const InputDecoration(
        labelText: 'Enter value',
        border: OutlineInputBorder(),
      ),
      onChanged: (value) {
        onChanged(double.tryParse(value) ?? 0);
      },
    );
  }
}
