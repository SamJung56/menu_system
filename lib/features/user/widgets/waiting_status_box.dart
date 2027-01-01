import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class WaitingStatusBox extends StatelessWidget {
  final int myNumber;
  final int currentTurn;
  final int estimatedTime;
  final String currentLang;
  final VoidCallback onRefresh;
  final VoidCallback onCancel;

  const WaitingStatusBox({
    super.key,
    required this.myNumber,
    required this.currentTurn,
    required this.estimatedTime,
    required this.currentLang,
    required this.onRefresh,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    // 간단한 다국어 매핑
    final String labelNumber = currentLang == 'ko' ? '내 대기번호' : 'My Number';
    final String labelTurn = currentLang == 'ko' ? '내 앞 대기팀' : 'Teams Ahead';
    final String labelTime = currentLang == 'ko' ? '예상 대기시간' : 'Estimated Time';
    final String labelUnitTeams = currentLang == 'ko' ? ' 팀' : ' Teams';
    final String labelUnitMins = currentLang == 'ko' ? ' 분' : ' Mins';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primaryBrown,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3))],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(labelNumber, style: const TextStyle(color: Colors.white70, fontSize: 16)),
              Text('#$myNumber', style: const TextStyle(color: AppTheme.accentGold, fontSize: 28, fontWeight: FontWeight.bold)),
            ],
          ),
          const Divider(color: Colors.white24, height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  Text(labelTurn, style: const TextStyle(color: Colors.white60, fontSize: 14)),
                  const SizedBox(height: 6),
                  Text('$currentTurn$labelUnitTeams', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
              Container(width: 1, height: 40, color: Colors.white24),
              Column(
                children: [
                  Text(labelTime, style: const TextStyle(color: Colors.white60, fontSize: 14)),
                  const SizedBox(height: 6),
                  Text('~$estimatedTime$labelUnitMins', style: const TextStyle(color: AppTheme.accentGold, fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onRefresh,
                  icon: const Icon(Icons.refresh, size: 18),
                  label: Text(currentLang == 'ko' ? '새로고침' : 'Refresh'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white38),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: onCancel,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red[700],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text(currentLang == 'ko' ? '대기 취소' : 'Cancel'),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}