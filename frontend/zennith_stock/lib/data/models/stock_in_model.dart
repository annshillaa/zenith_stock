import '../../domain/entities/stock_in.dart';

class StockInModel extends StockIn {
  StockInModel({
    required super.id,
    required super.tanggal,
    required super.qty,
    required super.kodeBarang,
    required super.namaBarang,
  });

  factory StockInModel.fromJson(Map<String, dynamic> json) {
    return StockInModel(
      id: json['id'],
      tanggal: json['tanggal'].toString().split('T')[0],
      qty: json['qty'],
      kodeBarang: json['kode_barang'],
      namaBarang: json['nama_barang'],
    );
  }
}