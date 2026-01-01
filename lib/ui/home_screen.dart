import 'package:flutter/material.dart';
import 'package:neodocs/ui/range_bar_component.dart';
import 'package:neodocs/ui/value_input_field.dart';
import 'package:provider/provider.dart';
import 'package:neodocs/ui/range_viewmodel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<RangeViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Range Visualizer')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: vm.isLoading
            ? const Center(child: CircularProgressIndicator())
            : vm.error != null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(vm.error!),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: vm.loadRanges,
                    child: const Text('Retry'),
                  ),
                ],
              )
            : Column(
                children: [
                  ValueInputField(onChanged: vm.updateInput),
                  const SizedBox(height: 24),
                  RangeBar(ranges: vm.ranges, value: vm.inputValue),
                ],
              ),
      ),
    );
  }
}
