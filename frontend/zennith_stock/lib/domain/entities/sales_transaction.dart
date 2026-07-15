class SalesTransaction {
  final int id;
  final String tanggal;
  final int qty;
  final String namaCustomer;
  final String namaSales;
  final String namaBarang;

  SalesTransaction({
    required this.id,
    required this.tanggal,
    required this.qty,
    required this.namaCustomer,
    required this.namaSales,
    required this.namaBarang,
  });
}