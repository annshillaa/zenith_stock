import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'package:zennith_shop/data/datasources/analytics_remote_data_source.dart';
import 'data/datasources/item_remote_data_source.dart';
import 'presentation/providers/item_provider.dart';
import 'presentation/pages/login_page.dart';
import 'presentation/providers/customer_provider.dart';
import 'data/datasources/customer_remote_data_source.dart';
import 'data/datasources/sales_transaction_remote_data_source.dart';
import 'presentation/providers/sales_transaction_provider.dart';
import 'data/datasources/stock_in_remote_data_source.dart';
import 'data/datasources/sales_remote_data_source.dart';
import 'presentation/providers/stock_in_provider.dart';
import 'presentation/providers/sales_provider.dart';
import 'presentation/providers/analytics_provider.dart';
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ItemProvider(ItemRemoteDataSource(http.Client())),
        ),
        ChangeNotifierProvider(
          create: (_) => CustomerProvider(CustomerRemoteDataSource(http.Client())),
        ),
        ChangeNotifierProvider(
          create: (_) => SalesTransactionProvider(SalesTransactionRemoteDataSource(http.Client())),
        ),
        ChangeNotifierProvider(
          create: (_) => StockInProvider(StockInRemoteDataSource(http.Client())),
        ),
        ChangeNotifierProvider(
          create: (_) => SalesProvider(SalesRemoteDataSource(http.Client())),
        ),
        ChangeNotifierProvider(
          create: (_) => AnalyticsProvider(AnalyticsRemoteDataSource(http.Client())),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zennith Stock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LoginPage(),
    );
  }
}