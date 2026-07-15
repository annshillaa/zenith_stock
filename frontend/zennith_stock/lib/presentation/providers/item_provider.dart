import 'package:flutter/material.dart';
import '../../data/datasources/item_remote_data_source.dart';
import '../../domain/entities/item.dart';

enum ProviderState { initial, loading, loaded, error }

class ItemProvider extends ChangeNotifier {
  final ItemRemoteDataSource dataSource;
  ItemProvider(this.dataSource);

  ProviderState state = ProviderState.initial;
  String errorMessage = '';

  List<Item> _allItem = [];
  List<Item> searchResults = [];

  Future<void> fetchItems() async {
    state = ProviderState.loading;
    notifyListeners();

    try {
      _allItem = await dataSource.getItems();
      searchResults = _allItem;
      state = ProviderState.loaded;
    } catch (e) {
      errorMessage = e.toString();
      state = ProviderState.error;
    }
    notifyListeners();
  }

  void searchItem(String query) {
    if (query.isEmpty) {
      searchResults = _allItem;
    } else {
      searchResults = _allItem.where((item) {
        return item.namaBarang.toLowerCase().contains(query.toLowerCase()) ||
               item.kodeBarang.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }
}