import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/errors/exceptions.dart';
import '../../core/utils/constants.dart';
import '../models/stock_in_model.dart';

class StockInRemoteDataSource {
  final http.Client client;

  StockInRemoteDataSource(this.client);

  Future<List<StockInModel>> getStockIn() async {
    final response = await client.get(Uri.parse('${Constants.baseUrl}/stock-in'));

    if (response.statusCode == 200) {
      final List result = json.decode(response.body)['data'];
      return result.map((e) => StockInModel.fromJson(e)).toList();
    } else {
      throw ServerException('Gagal memuat data stok masuk');
    }
  }
}