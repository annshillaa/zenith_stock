import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/errors/exceptions.dart';
import '../../core/utils/constants.dart';
import '../../domain/entities/sales.dart';

class SalesModel extends Sales {
  SalesModel({required super.id, required super.kodeSales, required super.namaSales});
  factory SalesModel.fromJson(Map<String, dynamic> json) {
    return SalesModel(id: json['id'], kodeSales: json['kode_sales'], namaSales: json['nama_sales']);
  }
}

class SalesRemoteDataSource {
  final http.Client client;
  SalesRemoteDataSource(this.client);

  Future<List<SalesModel>> getSales() async {
    final response = await client.get(Uri.parse('${Constants.baseUrl}/sales'));
    if (response.statusCode == 200) {
      final List result = json.decode(response.body)['data'];
      return result.map((e) => SalesModel.fromJson(e)).toList();
    } else {
      throw ServerException('Gagal memuat data sales');
    }
  }
}