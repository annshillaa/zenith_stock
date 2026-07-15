import 'package:flutter/material.dart';
import '../../data/datasources/stock_in_remote_data_source.dart';
import '../../domain/entities/stock_in.dart';
import 'item_provider.dart'; 

class StockInProvider extends ChangeNotifier {
  final StockInRemoteDataSource dataSource;
  StockInProvider(this.dataSource);

  ProviderState state = ProviderState.initial;
  String errorMessage = '';
  List<StockIn> stockIns = [];

  Future<void> fetchStockIn() async {
    state = ProviderState.loading;
    notifyListeners();

    try {
      stockIns = await dataSource.getStockIn();
      state = ProviderState.loaded;
    } catch (e) {
      errorMessage = e.toString();
      state = ProviderState.error;
    }
    notifyListeners();
  }
}