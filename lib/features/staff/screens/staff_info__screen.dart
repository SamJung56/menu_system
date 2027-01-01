import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../providers/attendance_provider.dart';

class StaffInfoScreen extends StatefulWidget {
  const StaffInfoScreen({super.key});

  @override
  State<StaffInfoScreen> createState() => _StaffInfoScreenState();
}

class _StaffInfoScreenState extends State<StaffInfoScreen> {
  final AttendanceProvider _attendanceProvider = AttendanceProvider();

  @override
  void initState() {
    super.initState();
    _attendanceProvider.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('내 정보 및 출퇴근')),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 사원 프로필 카드
              const Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: AppTheme.primaryBrown,
                        child: Icon(Icons.person, color: Colors.white, size: 35),
                      ),
                      SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('정성태 단기 근무자', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text('소속: 홀 서비스 (Part-time)', style: TextStyle(color: Colors.grey)),
                        ],
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // 출퇴근 타임 시스템 인터페이스
              Card(
                color: Colors.brown[50],
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      const Text('GPS 기반 근태 시스템', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryBrown)),
                      const SizedBox(height: 12),
                      Text(_attendanceProvider.statusMessage, style: const TextStyle(fontSize: 15, color: Colors.blueGrey)),
                      if (_attendanceProvider.clockInTime != null) ...[
                        const SizedBox(height: 8),
                        Text('출근 시간: ${_attendanceProvider.clockInTime!.toLocal().toString().substring(11, 19)}'),
                      ],
                      if (_attendanceProvider.clockOutTime != null && !_attendanceProvider.isClockedIn) ...[
                        Text('퇴근 시간: ${_attendanceProvider.clockOutTime!.toLocal().toString().substring(11, 19)}'),
                      ],
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: !_attendanceProvider.isClockedIn ? () => _attendanceProvider.clockIn() : null,
                        style: ElevatedButton.styleFrom(backgroundColor: AppTheme.accentGold),
                        child: const Text('출근 기록하기 (GPS)'),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: _attendanceProvider.isClockedIn ? () => _attendanceProvider.clockOut() : null,
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.red[400], foregroundColor: Colors.white),
                        child: const Text('퇴근 기록하기'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}