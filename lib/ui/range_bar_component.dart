import 'package:flutter/material.dart';
import 'package:neodocs/data/range_model.dart';
import 'package:neodocs/ui/range_indicator.dart';
import 'package:neodocs/ui/range_section_component.dart';

class RangeBar extends StatelessWidget {
  final List<RangeModel> ranges;
  final double value;

  const RangeBar({super.key, required this.ranges, required this.value});

  @override
  Widget build(BuildContext context) {
    final min = ranges.first.min;
    final max = ranges.last.max;

    final clampedValue = value.clamp(min, max);
    final percentage = (clampedValue - min) / (max - min);
    final totalRange = max - min;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: SizedBox(
            height: 56,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final barWidth = constraints.maxWidth;
                final min = ranges.first.min;
                final max = ranges.last.max;
                final totalRange = max - min;

                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: 16,
                      left: 0,
                      right: 0,
                      child: Row(
                        children: List.generate(ranges.length, (index) {
                          final range = ranges[index];
                          final flex =
                              (((range.max - range.min) / totalRange) * 100)
                                  .round();

                          final isFirst = index == 0;
                          final isLast = index == ranges.length - 1;

                          return Expanded(
                            flex: flex,
                            child: RangeSection(
                              range: range,
                              isActive:
                                  value >= range.min && value <= range.max,
                              borderRadius: BorderRadius.horizontal(
                                left: isFirst
                                    ? const Radius.circular(8)
                                    : Radius.zero,
                                right: isLast
                                    ? const Radius.circular(8)
                                    : Radius.zero,
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    for (int i = 0; i < ranges.length; i++) ...[
                      if (i == 0)
                        Positioned(
                          left: 0,
                          bottom: -5,
                          child: _BoundaryLabel(
                            text: ranges.first.min.toStringAsFixed(0),
                          ),
                        ),
                      Positioned(
                        left: ((ranges[i].max - min) / totalRange) * barWidth,
                        top: i.isEven ? 0 : null,
                        bottom: i.isOdd ? -5 : null,
                        child: _BoundaryLabel(
                          text: ranges[i].max.toStringAsFixed(0),
                          alignRight: true,
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ),

        RangeIndicator(percentage: percentage, value: value),
      ],
    );
  }
}

class _BoundaryLabel extends StatelessWidget {
  final String text;
  final bool alignRight;

  const _BoundaryLabel({required this.text, this.alignRight = false});

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: alignRight ? const Offset(-8, 0) : Offset.zero,
      child: Text(
        text,
        style: const TextStyle(fontSize: 10, color: Colors.black54),
      ),
    );
  }
}
