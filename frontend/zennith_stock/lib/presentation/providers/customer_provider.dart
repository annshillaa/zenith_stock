import 'package:flutter/material.dart';
import '../../data/datasources/customer_remote_data_source.dart';
import '../../domain/entities/customer.dart';
import 'item_provider.dart'; 

class CustomerProvider extends ChangeNotifier {
  final CustomerRemoteDataSource dataSource;
  CustomerProvider(this.dataSource);

  ProviderState state = ProviderState.initial;
  String errorMessage = '';
  List<Customer> customers = [];

  Future<void> fetchCustomers() async {
    state = ProviderState.loading;
    notifyListeners();

    try {
      customers = await dataSource.getCustomers();
      state = ProviderState.loaded;
    } catch (e) {
      errorMessage = e.toString();
      state = ProviderState.error;
    }
    notifyListeners();
  }
}