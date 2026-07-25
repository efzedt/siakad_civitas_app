import 'package:flutter/material.dart';

class PresensiScreen extends StatelessWidget {
  const PresensiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text("Presensi",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          bottom: const TabBar(
            labelColor: Color(0xFF2C44D4),
            unselectedLabelColor: Colors.grey,
            indicatorColor: Color(0xFF2C44D4),
            indicatorWeight: 3,
            tabs: [
              Tab(text: "Kuliah"),
              Tab(text: "Ujian"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _PresensiList(), // Tab Kuliah
            Center(
                child: Text("Data Presensi Ujian Belum Tersedia")), // Tab Ujian
          ],
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF2C44D4),
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("2025 / 2026 Genap",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              SizedBox(width: 8),
              Icon(Icons.keyboard_arrow_down, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}

class _PresensiList extends StatelessWidget {
  const _PresensiList();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 80),
      children: [
        _buildPresensiItem("Pengujian Perangkat Lunak", "019ccdf1d99378...",
            "Eksekutif B", "12/13", 92.3),
        _buildPresensiItem("Pemrograman Aplikasi Mobile", "019cce0be7d57a...",
            "Eksekutif B", "11/13", 84.6),
        _buildPresensiItem("Pembelajaran Mesin", "019cd0287bdb7a...",
            "Eksekutif B", "11/13", 84.6),
        _buildPresensiItem("Keamanan Aplikasi Mobile", "019cd54ea31370...",
            "Eksekutif B", "12/16", 75.0),
        _buildPresensiItem("Pemrograman Back-End", "019cd5da3b8177...",
            "Eksekutif B", "16/16", 100.0),
        _buildPresensiItem("Pengujian Penetrasi Aplikasi Mobile",
            "019cd84e03e47e...", "Eksekutif B", "13/14", 92.9),
        _buildPresensiItem("Keamanan Informasi & Jaringan",
            "TI2270xfKZPNMiv...", "Eksekutif B", "0/0", 0.0),
      ],
    );
  }

  Widget _buildPresensiItem(String subject, String code, String type,
      String fraction, double percentage) {
    // Penentuan warna persentase: >= 90 hijau, >= 80 oranye, < 80 merah
    Color percentColor = Colors.red;
    if (percentage >= 90) {
      percentColor = Colors.teal;
    } else if (percentage >= 80) {
      percentColor = Colors.orange;
    }

    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(subject,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: Text(code,
                          style: const TextStyle(
                              color: Colors.orange, fontSize: 12),
                          overflow: TextOverflow.ellipsis),
                    ),
                    const Text("  |  ",
                        style: TextStyle(color: Colors.grey, fontSize: 12)),
                    Text(type,
                        style:
                            const TextStyle(color: Colors.teal, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Text(fraction,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(width: 16),
          SizedBox(
            width: 45,
            child: Text(
              "${percentage.toStringAsFixed(1)}%",
              style: TextStyle(
                  color: percentColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 14),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
