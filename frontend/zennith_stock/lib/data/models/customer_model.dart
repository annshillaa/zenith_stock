import '../../domain/entities/customer.dart';

class CustomerModel extends Customer {
  CustomerModel({
    required super.id,
    required super.kodeCustomer,
    required super.namaCustomer,
    required super.alamat,
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      id: json['id'],
      kodeCustomer: json['kode_customer'],
      namaCustomer: json['nama_customer'],
      alamat: json['alamat'],
    );
  }
}