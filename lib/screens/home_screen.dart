import 'package:flutter/material.dart';
import '../widgets/top_bar.dart';
import '../widgets/profile_card.dart';
import '../widgets/academic_stats.dart';
import '../widgets/menu_grid.dart';
import '../widgets/schedule_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TopBar(),
              const ProfileCard(),
              const AcademicStats(),
              _buildSectionTitle("Menu Akademik"),
              const MenuGrid(),
              _buildSectionTitle("Jadwal Kuliah Hari Ini"),
              const ScheduleList(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
      ),
    );
  }
}