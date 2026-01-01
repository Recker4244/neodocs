import 'package:flutter/material.dart';
import 'package:neodocs/data/range_model.dart';
import 'package:neodocs/data/range_repository.dart';

class RangeViewModel extends ChangeNotifier {
  final RangeRepository _repository = RangeRepository();

  List<RangeModel> ranges = [];
  double inputValue = 0;
  bool isLoading = false;
  String? error;

  Future<void> loadRanges() async {
    isLoading = true;
    notifyListeners();

    try {
      ranges = await _repository.fetchRanges();
      error = null;
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  void updateInput(double value) {
    inputValue = value;
    notifyListeners();
  }
}
