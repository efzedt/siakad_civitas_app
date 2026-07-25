import 'package:flutter/material.dart';
import '../models/student_model.dart';
import '../models/schedule_model.dart';

// TODO: SESUAIKAN DENGAN DATA PRIBADIMU
final myProfile = StudentProfile(
  name: "Faizal Aldiansyah", 
  nim: "1224001", // Ganti dengan NIM asli kamu
  prodi: "Sistem Informasi",
  faculty: "Fakultas Ilmu Komputer",
  university: "Institut Teknologi Tangerang Selatan",
  ipk: 3.85,
  ips: 3.90,
  totalSks: 84,
  status: "AKTIF",
);

final todaySchedules = [
  ScheduleItem(
    subject: "Pemrograman Aplikasi Mobile",
    lecturer: "Bambang Widodo, S.Kom., M.TI.",
    time: "17.00 - 19.30 WIB",
    room: "Ruang Lab Mac - A201",
  ),
  ScheduleItem(
    subject: "Keamanan Sistem Informasi",
    lecturer: "Dr. Ahmad Fauzi, M.Kom.",
    time: "19.45 - 21.30 WIB",
    room: "Ruang Teori - B104",
  ),
];

final List<Map<String, dynamic>> menuItems = [
  {"title": "KRS", "icon": Icons.assignment_rounded, "color": const Color(0xFF3B82F6)},
  {"title": "KHS / Nilai", "icon": Icons.fact_check_rounded, "color": const Color(0xFF10B981)},
  {"title": "Jadwal", "icon": Icons.calendar_today_rounded, "color": const Color(0xFFF59E0B)},
  {"title": "Presensi", "icon": Icons.fingerprint_rounded, "color": const Color(0xFFEF4444)},
  {"title": "Keuangan", "icon": Icons.account_balance_wallet_rounded, "color": const Color(0xFF8B5CF6)},
  {"title": "Transkrip", "icon": Icons.school_rounded, "color": const Color(0xFF06B6D4)},
  {"title": "Kalender", "icon": Icons.event_note_rounded, "color": const Color(0xFFEC4899)},
  {"title": "Berita", "icon": Icons.campaign_rounded, "color": const Color(0xFF64748B)},
];