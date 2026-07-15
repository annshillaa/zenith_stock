import 'package:flutter/material.dart';
import '../../data/datasources/sales_remote_data_source.dart';
import '../../domain/entities/sales.dart';
import 'item_provider.dart';

class SalesProvider extends ChangeNotifier {
  final SalesRemoteDataSource dataSource;
  SalesProvider(this.dataSource);

  ProviderState state = ProviderState.initial;
  String errorMessage = '';
  List<Sales> salesList = [];

  Future<void> fetchSales() async {
    state = ProviderState.loading;
    notifyListeners();
    try {
      salesList = await dataSource.getSales();
      state = ProviderState.loaded;
    } catch (e) {
      errorMessage = e.toString();
      state = ProviderState.error;
    }
    notifyListeners();
  }
}