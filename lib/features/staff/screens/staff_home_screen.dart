import 'package:flutter/material.dart';
import 'staff_info__screen.dart';
import 'staff_schedule_screen.dart';

class StaffHomeScreen extends StatelessWidget {
  const StaffHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('근무자 워크스페이스')),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.badge_outlined, size: 80, color: Colors.brown),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                icon: const Icon(Icons.timer),
                label: const Text('출퇴근 인증 / 내 정보'),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const StaffInfoScreen()),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                icon: const Icon(Icons.calendar_today),
                label: const Text('개인 배정 배차/근무표 조회'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.brown[400], foregroundColor: Colors.white),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const StaffScheduleScreen()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}