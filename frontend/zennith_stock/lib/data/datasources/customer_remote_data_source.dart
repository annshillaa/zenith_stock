import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/errors/exceptions.dart';
import '../../core/utils/constants.dart';
import '../models/customer_model.dart';

class CustomerRemoteDataSource {
  final http.Client client;

  CustomerRemoteDataSource(this.client);

  Future<List<CustomerModel>> getCustomers() async {
    final response = await client.get(Uri.parse('${Constants.baseUrl}/customers'));

    if (response.statusCode == 200) {
      final List result = json.decode(response.body)['data']; 
      return result.map((e) => CustomerModel.fromJson(e)).toList();
    } else {
      throw ServerException('Gagal memuat data customer');
    }
  }
}