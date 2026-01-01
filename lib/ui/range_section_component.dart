import 'package:flutter/material.dart';
import 'package:neodocs/data/range_model.dart';
import '../../utils/color_utils.dart';

class RangeSection extends StatelessWidget {
  final RangeModel range;
  final bool isActive;
  final BorderRadius borderRadius;

  const RangeSection({
    super.key,
    required this.range,
    required this.isActive,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: range.meaning,
      waitDuration: const Duration(milliseconds: 300),
      child: Container(
        height: 30,
        decoration: BoxDecoration(
          color: hexToColor(range.color),
          borderRadius: borderRadius,
        ),
      ),
    );
  }
}
