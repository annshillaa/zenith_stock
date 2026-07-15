import 'package:flutter/material.dart';
import '../../data/datasources/sales_transaction_remote_data_source.dart';
import '../../domain/entities/sales_transaction.dart';
import 'item_provider.dart'; 

class SalesTransactionProvider extends ChangeNotifier {
  final SalesTransactionRemoteDataSource dataSource;
  SalesTransactionProvider(this.dataSource);

  ProviderState state = ProviderState.initial;
  String errorMessage = '';
  List<SalesTransaction> transactions = [];

  Future<void> fetchTransactions() async {
    state = ProviderState.loading;
    notifyListeners();

    try {
      transactions = await dataSource.getSalesTransactions();
      state = ProviderState.loaded;
    } catch (e) {
      errorMessage = e.toString();
      state = ProviderState.error;
    }
    notifyListeners();
  }
}