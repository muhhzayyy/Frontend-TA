import 'package:flutter/material.dart';

class BarangPage extends StatelessWidget {
  const BarangPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> barangList = [
      {"nama": "Camera canon g7x m5", "stok": "5", "lokasi": "Gudang A"},
      {"nama": "Background kain hitam", "stok": "3", "lokasi": "Gudang B"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Barang"), backgroundColor: Colors.red),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: barangList.length,
        itemBuilder: (context, index) {
          var item = barangList[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border(left: BorderSide(color: Colors.red, width: 4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item["nama"]!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 5),
                Text("Stok: ${item["stok"]}"),
                Text("Lokasi: ${item["lokasi"]}"),
                const SizedBox(height: 10),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () {
                    // nanti bisa ke detail / pinjam
                  },
                  child: const Text("Pinjam"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
