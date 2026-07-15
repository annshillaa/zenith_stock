import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/errors/exceptions.dart';
import '../../core/utils/constants.dart';
import '../models/sales_transaction_model.dart';

class SalesTransactionRemoteDataSource {
  final http.Client client;

  SalesTransactionRemoteDataSource(this.client);

  Future<List<SalesTransactionModel>> getSalesTransactions() async {
    final response = await client.get(Uri.parse('${Constants.baseUrl}/sales-transactions'));

    if (response.statusCode == 200) {
      final List result = json.decode(response.body)['data'];
      return result.map((e) => SalesTransactionModel.fromJson(e)).toList();
    } else {
      throw ServerException('Gagal memuat data transaksi penjualan');
    }
  }
}