import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class StaffScheduleScreen extends StatelessWidget {
  const StaffScheduleScreen({super.key});

  // 고정된 임시 스케줄 리스트 데이터
  final List<Map<String, String>> _mockSchedules = const [
    {'date': '2026-06-18', 'shift': '오전 파트 (11:00 ~ 15:00)', 'role': '홀 매니저'},
    {'date': '2026-06-19', 'shift': '오후 파트 (17:00 ~ 22:00)', 'role': '카운터 및 정산'},
    {'date': '2026-06-21', 'shift': '풀 타임 (11:00 ~ 22:00)', 'role': '주방 보조'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('내 근무 일정')),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 12),
                child: Text('배정된 확정 스케줄 목록', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryBrown)),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: _mockSchedules.length,
                  itemBuilder: (context, index) {
                    final sched = _mockSchedules[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading: const Icon(Icons.calendar_month, color: AppTheme.accentGold),
                        title: Text(sched['date']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('${sched['shift']}\n담당: ${sched['role']}'),
                        isThreeLine: true,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}