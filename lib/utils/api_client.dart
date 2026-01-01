import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:neodocs/constants.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  Future<List<dynamic>> getRanges() async {
    final response = await http.get(
      Uri.parse(ApiConstants.baseUrl),
      headers: {'Authorization': 'Bearer ${ApiConstants.token}'},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to fetch ranges');
    }
  }
}
