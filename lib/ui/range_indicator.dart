import 'package:flutter/material.dart';

class RangeIndicator extends StatelessWidget {
  final double percentage;
  final double value;

  const RangeIndicator({
    super.key,
    required this.percentage,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: SizedBox(
        height: 44,
        child: AnimatedAlign(
          alignment: Alignment(percentage * 2 - 1, 0),
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.arrow_drop_up, size: 24, color: Colors.black),
              Text(
                value.toStringAsFixed(1),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
