import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.network(
                'https://cdn-icons-png.flaticon.com/512/8062/8062214.png',
                height: 36,
                errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.school,
                    size: 36,
                    color: Color(0xFF1E3A8A)),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "CIVITAS ITTS",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1E3A8A),
                        letterSpacing: 0.5),
                  ),
                  Text(
                    myProfile.faculty,
                    style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ],
          ),
          IconButton(
            onPressed: () {},
            icon: const Badge(
              label: Text("2"),
              child: Icon(Icons.notifications_outlined,
                  color: Color(0xFF1E3A8A), size: 28),
            ),
          ),
        ],
      ),
    );
  }
}
