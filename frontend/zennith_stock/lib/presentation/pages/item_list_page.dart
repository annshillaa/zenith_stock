import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/item_provider.dart';
import 'item_detail_page.dart';

class ItemListPage extends StatefulWidget {
  const ItemListPage({Key? key}) : super(key: key);

  @override
  _ItemListPageState createState() => _ItemListPageState();
}

class _ItemListPageState extends State<ItemListPage> {
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() => 
      Provider.of<ItemProvider>(context, listen: false).fetchItems()
    );
  }

  // Fungsi pembantu untuk menentukan warna badge berdasarkan jumlah stok
  Color _getStockColor(int stok) {
    if (stok <= 0) return Colors.red;
    if (stok <= 10) return Colors.orange;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Master Stok Barang',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blue.shade700,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: Column(
        children: [
          // 1. Desain Search Bar Modern dengan Elevasi Ringan
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.blue.shade700,
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: TextField(
                  controller: _searchCtrl,
                  decoration: InputDecoration(
                    hintText: 'Cari berdasarkan kode atau nama...',
                    hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
                    prefixIcon: Icon(Icons.search, color: Colors.blue.shade700),
                    suffixIcon: _searchCtrl.text.isNotEmpty 
                      ? IconButton(
                          icon: const Icon(Icons.clear, color: Colors.grey),
                          onPressed: () {
                            _searchCtrl.clear();
                            Provider.of<ItemProvider>(context, listen: false).searchItem('');
                            setState(() {});
                          },
                        )
                      : null,
                    border: InputBorder.none,
                  ),
                  onChanged: (value) {
                    Provider.of<ItemProvider>(context, listen: false).searchItem(value);
                    setState(() {}); // Untuk memperbarui tombol clear
                  },
                ),
              ),
            ),
          ),

          // 2. Daftar Barang (List View) dengan Efek Kartu Modis
          Expanded(
            child: Consumer<ItemProvider>(
              builder: (context, provider, child) {
                if (provider.state == ProviderState.loading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (provider.state == ProviderState.error) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Text(
                        provider.errorMessage, 
                        style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
                      ),
                    ),
                  );
                } else if (provider.searchResults.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          'Barang tidak ditemukan',
                          style: TextStyle(color: Colors.grey[600], fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                  itemCount: provider.searchResults.length,
                  itemBuilder: (context, index) {
                    final item = provider.searchResults[index];
                    final stockColor = _getStockColor(item.stok);

                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      elevation: 1,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.inventory_2_outlined, color: Colors.blue.shade700),
                        ),
                        title: Text(
                          item.namaBarang,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(
                            item.kodeBarang,
                            style: TextStyle(color: Colors.grey[600], fontSize: 13, letterSpacing: 0.5),
                          ),
                        ),
                        // Badge Status Stok di Sisi Kanan
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: stockColor.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: stockColor.withValues(alpha: 0.3), width: 1),
                          ),
                          child: Text(
                            '${item.stok} Pcs',
                            style: TextStyle(
                              color: stockColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ItemDetailPage(item: item),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}