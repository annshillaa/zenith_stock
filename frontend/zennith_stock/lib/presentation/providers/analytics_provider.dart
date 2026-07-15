import 'package:flutter/material.dart';
import '../../data/datasources/analytics_remote_data_source.dart';

class AnalyticsProvider extends ChangeNotifier {
  final AnalyticsRemoteDataSource dataSource;
  AnalyticsProvider(this.dataSource);

  String topSales = '-';
  String topCustomer = '-';
  String topItem = '-';
  bool isLoading = false;

  Future<void> fetchAnalytics() async {
    isLoading = true;
    notifyListeners();

    try {
      topSales = await dataSource.getTopSales();
      topCustomer = await dataSource.getTopCustomer();
      topItem = await dataSource.getTopItem();
    } catch (e) {
    }

    isLoading = false;
    notifyListeners();
  }
}