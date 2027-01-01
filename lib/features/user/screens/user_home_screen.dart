import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/translation_helper.dart';
import 'menu_board_screen.dart';
import 'reservation_screen.dart';
import 'waiting_screen.dart';

class UserHomeScreen extends StatelessWidget {
  final String currentLang;
  const UserHomeScreen({super.key, required this.currentLang});

  @override
  Widget build(BuildContext context) {
    // 다국어 소개글 세팅
    final Map<String, String> introTexts = {
      'ko': '참숯으로 구워내 육즙이 살아있는 전통 성수동 석갈비입니다. 편안한 공간에서 최고의 맛을 전해드립니다.',
      'zh': '用真炭火烤製，肉汁豐富 Tradition 聖水洞石排骨。在舒適的空間為您呈現最佳美味。',
      'ja': '本物の炭火で焼き上げ、肉汁が溢れる伝統の聖水洞ソッカルビです。快適な空間で最高の味をお届けします。',
      'en': 'Traditional Seongsu-dong Seokgalbi, grilled over real charcoal to preserve its rich juices. We bring you the best taste in a comfortable space.',
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(TranslationHelper.getTxt(currentLang, 'home')),
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 메인 배너 영역 이미지 플레이스홀더
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: AppTheme.primaryBrown.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.store, size: 60, color: AppTheme.primaryBrown),
              ),
              const SizedBox(height: 20),

              // 가게 소개글
              Text(
                introTexts[currentLang] ?? introTexts['ko']!,
                style: const TextStyle(fontSize: 16, height: 1.5),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              // 영업 정보 카드
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      _buildInfoRow(Icons.calendar_today, AppConstants.opDays),
                      const Divider(),
                      _buildInfoRow(Icons.access_time, '${TranslationHelper.getTxt(currentLang, 'hours_info')}: ${AppConstants.opHours}'),
                      _buildInfoRow(Icons.pause, '${TranslationHelper.getTxt(currentLang, 'break_info')}: ${AppConstants.breakTime}'),
                      _buildInfoRow(Icons.alarm, '${TranslationHelper.getTxt(currentLang, 'lo_info')}: ${AppConstants.lastOrder}'),
                    ],
                  ),
                ),
              ),
              const Spacer(),

              // 주요 기능 진입 버튼 링크 삼총사
              ElevatedButton.icon(
                icon: const Icon(Icons.menu_book),
                label: Text(TranslationHelper.getTxt(currentLang, 'menu')),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MenuBoardScreen(currentLang: currentLang)),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                icon: const Icon(Icons.event),
                label: Text(TranslationHelper.getTxt(currentLang, 'reserve')),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.brown[400], foregroundColor: Colors.white),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ReservationScreen(currentLang: currentLang)),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                icon: const Icon(Icons.access_alarm),
                label: Text(TranslationHelper.getTxt(currentLang, 'waiting')),
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryBrown, foregroundColor: Colors.white),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => WaitingScreen(currentLang: currentLang)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppTheme.primaryBrown),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}