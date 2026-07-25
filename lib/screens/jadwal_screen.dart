import 'package:flutter/material.dart';

class JadwalScreen extends StatelessWidget {
  const JadwalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text("Jadwal",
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
              Tab(text: "UTS"),
              Tab(text: "UAS"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _JadwalList(), // Tab Kuliah
            Center(child: Text("Jadwal UTS Belum Tersedia")), // Tab UTS
            Center(child: Text("Jadwal UAS Belum Tersedia")), // Tab UAS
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

class _JadwalList extends StatelessWidget {
  const _JadwalList();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 80),
      children: [
        _buildDayHeader("Senin"),
        _buildScheduleItem(
            "Pembelajaran Mesin", "Online 4", "Eksekutif B", "17:00 - 19:00"),
        _buildScheduleItem("Keamanan Informasi & Jaringan", "Online 1",
            "Eksekutif B", "19:00 - 21:00"),
        _buildDayHeader("Selasa"),
        _buildScheduleItem(
            "Pemrograman Back-End", "Online 4", "Eksekutif B", "19:00 - 21:00"),
        _buildDayHeader("Rabu"),
        _buildScheduleItem("Keamanan Aplikasi Mobile", "Online 4",
            "Eksekutif B", "17:00 - 19:00"),
        _buildScheduleItem("Pengujian Penetrasi Aplikasi Mobile", "Online 1",
            "Eksekutif B", "19:00 - 20:20"),
        _buildDayHeader("Kamis"),
        _buildScheduleItem("Pemrograman Aplikasi Mobile", "Online 4",
            "Eksekutif B", "17:00 - 19:00"),
        _buildDayHeader("Jumat"),
      ],
    );
  }

  Widget _buildDayHeader(String day) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF3F4F6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Text(
        day,
        style: const TextStyle(
            fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87),
      ),
    );
  }

  Widget _buildScheduleItem(
      String subject, String room, String type, String time) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                    Text(room,
                        style: const TextStyle(
                            color: Colors.orange, fontSize: 12)),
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
          Text(time,
              style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 13,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
