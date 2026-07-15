import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/utils/constants.dart';

class AnalyticsRemoteDataSource {
  final http.Client client;
  AnalyticsRemoteDataSource(this.client);

  Future<String> getTopSales() async {
    final response = await client.get(Uri.parse('${Constants.baseUrl}/analytics/top-sales'));
    if (response.statusCode == 200) {
      return json.decode(response.body)['data']['nama_sales'] ?? '-';
    }
    return '-';
  }

  Future<String> getTopCustomer() async {
    final response = await client.get(Uri.parse('${Constants.baseUrl}/analytics/top-customer'));
    if (response.statusCode == 200) {
      return json.decode(response.body)['data']['nama_customer'] ?? '-';
    }
    return '-';
  }

  Future<String> getTopItem() async {
    final response = await client.get(Uri.parse('${Constants.baseUrl}/analytics/top-item'));
    if (response.statusCode == 200) {
      return json.decode(response.body)['data']['nama_barang'] ?? '-';
    }
    return '-';
  }
}

