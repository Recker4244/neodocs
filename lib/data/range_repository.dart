import 'package:neodocs/data/range_model.dart';
import 'package:neodocs/utils/api_client.dart';

class RangeRepository {
  final ApiClient _client = ApiClient();

  Future<List<RangeModel>> fetchRanges() async {
    final data = await _client.getRanges();
    return data.map((e) => RangeModel.fromJson(e)).toList();
  }
}
