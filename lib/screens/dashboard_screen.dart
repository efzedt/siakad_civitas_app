import 'package:flutter/material.dart';
import 'jadwal_screen.dart';
import 'presensi_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Stack(
          children: [
            // Blue Background Header
            Container(
              height: 280,
              decoration: const BoxDecoration(
                color: Color(0xFF2C44D4),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    // Header Profile
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.white,
                          child:
                              Icon(Icons.person, size: 35, color: Colors.grey),
                        ),
                        const SizedBox(width: 15),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "FAIZAL ALDIANSYAH",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "S1 - Teknologi Informasi",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(height: 15),

                    // Dosen PA Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        border:
                            Border.all(color: Colors.white.withOpacity(0.5)),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: "Dosen PA/Wali ",
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 12),
                            ),
                            TextSpan(
                              text: "MUHAMAD YUSUF S.Kom., M.Kom",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Jadwal Hari Ini Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF00B4D8),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: const [
                                Row(
                                  children: [
                                    Icon(Icons.calendar_month,
                                        color: Colors.white, size: 18),
                                    SizedBox(width: 8),
                                    Text(
                                      "Jadwal Hari Ini",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Icon(Icons.keyboard_arrow_down,
                                        color: Colors.white, size: 18),
                                  ],
                                ),
                                Text(
                                  "25 Jul 2026",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 24),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.assignment_outlined,
                                  size: 40,
                                  color: Colors.indigo[100],
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  "Tidak ada jadwal pertemuan kuliah",
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 13),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Main Menu Grid
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: GridView.count(
                        crossAxisCount: 4,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 20,
                        crossAxisSpacing: 10,
                        childAspectRatio: 0.75,
                        children: [
                          _buildMenuIcon(context, Icons.fact_check, "Presensi",
                              const Color(0xFFF97316), () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const PresensiScreen()),
                            );
                          }),
                          _buildMenuIcon(context, Icons.book, "Tugas",
                              const Color(0xFF0EA5E9), () {
                            _showSnackBar(context, "Membuka menu Tugas");
                          }),
                          _buildMenuIcon(context, Icons.receipt_long,
                              "Biaya Kuliah", const Color(0xFF8B5CF6), () {
                            _showSnackBar(context, "Membuka menu Biaya Kuliah");
                          }),
                          _buildMenuIcon(context, Icons.library_books,
                              "KRSS/KRS", const Color(0xFF10B981), () {
                            _showSnackBar(context, "Membuka menu KRSS/KRS");
                          }),
                          _buildMenuIcon(context, Icons.calendar_today,
                              "Jadwal", const Color(0xFFD946EF), () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const JadwalScreen()),
                            );
                          }),
                          _buildMenuIcon(context, Icons.campaign, "Kegiatan",
                              const Color(0xFFF59E0B), () {
                            _showSnackBar(context, "Membuka menu Kegiatan");
                          }),
                          _buildMenuIcon(context, Icons.assignment, "Nilai",
                              const Color(0xFF3B82F6), () {
                            _showSnackBar(context, "Membuka menu Nilai");
                          }),
                          _buildMenuIcon(context, Icons.forum, "Kuesioner",
                              const Color(0xFF9333EA), () {
                            _showSnackBar(context, "Membuka menu Kuesioner");
                          }),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Horizontal Cards (Tugas Kuliah & Tagihan)
                    Row(
                      children: [
                        Expanded(
                          child: _buildBottomCard("Tugas Kuliah",
                              Icons.book_outlined, Colors.deepOrange),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildBottomCard(
                              "Tagihan", Icons.payments_outlined, Colors.blue),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),
                    Center(
                      child: Column(
                        children: const [
                          Text(
                            "Ada kendala atau masukan dengan aplikasi?",
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                          Text(
                            "Laporkan kendala disini",
                            style: TextStyle(
                              color: Color(0xFF2C44D4),
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget builder untuk Ikon Menu
  Widget _buildMenuIcon(BuildContext context, IconData icon, String title,
      Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontSize: 11, color: Colors.black87),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // Widget builder untuk Kartu Bagian Bawah
  Widget _buildBottomCard(String title, IconData icon, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 18),
              const SizedBox(width: 8),
              Text(
                title,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Center(
            child: Column(
              children: [
                Icon(Icons.article_outlined, size: 30, color: Colors.grey[300]),
                const SizedBox(height: 8),
                Text(
                  "Belum ada ${title.split(' ')[0]}",
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // Fungsi tambahan untuk memberikan feedback saat menu lain diklik
  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(milliseconds: 800),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
