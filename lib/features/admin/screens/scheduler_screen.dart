import 'package:flutter/material.dart';

class SchedulerScreen extends StatelessWidget {
  const SchedulerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('근무표 배치 시스템')),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('스케줄 배정 자동 매트릭스', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  children: const [
                    ListTile(leading: CircleAvatar(child: Text('월')), title: Text('오픈 타임(10시~16시)'), subtitle: Text('근무자: 정성태, 김철수')),
                    Divider(),
                    ListTile(leading: CircleAvatar(child: Text('화')), title: Text('미들 앤 마감(16시~22시)'), subtitle: Text('근무자: 이영희, 박영수')),
                    Divider(),
                    ListTile(leading: CircleAvatar(child: Text('수')), title: Text('오픈 타임(10시~16시)'), subtitle: Text('근무자: 정성태, 박영수')),
                  ],
                ),
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.auto_awesome),
                label: const Text('스케줄 확정 및 알림 발송'),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('전 직원 스마트폰 앱으로 근무 알림이 전송되었습니다.')));
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}