import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class AcademicStats extends StatelessWidget {
  const AcademicStats({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _buildStatBox("IPK", myProfile.ipk.toStringAsFixed(2),
              Icons.workspace_premium, const Color(0xFF10B981)),
          const SizedBox(width: 12),
          _buildStatBox("IPS Semester", myProfile.ips.toStringAsFixed(2),
              Icons.trending_up, const Color(0xFF3B82F6)),
          const SizedBox(width: 12),
          _buildStatBox("Total SKS", "${myProfile.totalSks}",
              Icons.auto_stories, const Color(0xFFF59E0B)),
        ],
      ),
    );
  }

  Widget _buildStatBox(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.withOpacity(0.15)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B)),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
