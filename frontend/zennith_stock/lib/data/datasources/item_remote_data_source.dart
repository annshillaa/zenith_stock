import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/errors/exceptions.dart';
import '../../core/utils/constants.dart';
import '../models/item_model.dart';

class ItemRemoteDataSource {
  final http.Client client;

  ItemRemoteDataSource(this.client);

  Future<List<ItemModel>> getItems() async {
    final response = await client.get(Uri.parse('${Constants.baseUrl}/items'));

    if (response.statusCode == 200) {
      final List result = json.decode(response.body)['data']; 
      return result.map((e) => ItemModel.fromJson(e)).toList();
    } else {
      throw ServerException('Gagal memuat data barang dari server');
    }
  }
}