import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2C44D4),
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("Pengumuman",
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20)),
            Text("Pengumuman dan pemberitahuan kampus",
                style: TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF2C44D4),
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search, color: Colors.grey),
                  hintText: 'Cari notifikasi',
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                _buildTabPill("Semua", true),
                const SizedBox(width: 10),
                _buildTabPill("Akademik", false),
                const SizedBox(width: 10),
                _buildTabPill("Keuangan", false),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 8),
              children: [
                _buildNotifItem(
                    "PEMBERITAHUAN PELAKSANAAN UJIAN AKHIR SEMESTER (UAS)...",
                    "SURAT EDARANNomor : 003/SE/WAREK1/ITTS/VII/2026...",
                    "02/07/2026"),
                _buildNotifItem(
                    "PEMBERITAHUAN LIBUR IDUL ADHA 1447 H, CUTI BERSAMA...",
                    "SURAT EDARANNomor : 004/SE/WAREK1/ITTS/V/2026...",
                    "26/05/2026"),
                _buildNotifItem(
                    "Pemberitahuan Kuliah Asinkron, Libur Kenaikan Yesus...",
                    "SURAT EDARANNomor : 002/SE/WAREK1/ITTS/V/2026...",
                    "13/05/2026"),
                _buildNotifItem(
                    "PELAKSANAAN UJIAN TENGAH SEMESTER (UTS) SEMESTER...",
                    "SURAT EDARANNomor : 001/SE/WAREK1/ITTS/V/2026...",
                    "08/05/2026"),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTabPill(String text, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF2C44D4) : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: isSelected ? const Color(0xFF2C44D4) : Colors.grey.shade300),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildNotifItem(String title, String desc, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.assignment_rounded,
                color: Colors.white, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(title,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 13),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                    ),
                    const SizedBox(width: 8),
                    Text(date,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(desc,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          )
        ],
      ),
    );
  }
}
