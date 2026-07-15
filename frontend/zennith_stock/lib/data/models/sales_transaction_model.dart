import '../../domain/entities/sales_transaction.dart';

class SalesTransactionModel extends SalesTransaction {
  SalesTransactionModel({
    required super.id,
    required super.tanggal,
    required super.qty,
    required super.namaCustomer,
    required super.namaSales,
    required super.namaBarang,
  });

  factory SalesTransactionModel.fromJson(Map<String, dynamic> json) {
    return SalesTransactionModel(
      id: json['id'],
      tanggal: json['tanggal'].toString().split('T')[0], 
      qty: json['qty'],
      namaCustomer: json['nama_customer'],
      namaSales: json['nama_sales'],
      namaBarang: json['nama_barang'],
    );
  }
}