import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class MenuItemCard extends StatelessWidget {
  final Map<String, dynamic> item;
  final String currentLang;
  final double exchangeRate; // NTD 환율 (예: 0.024)

  const MenuItemCard({
    super.key,
    required this.item,
    required this.currentLang,
    required this.exchangeRate,
  });

  @override
  Widget build(BuildContext context) {
    // 언어별 이름 및 설명 추출 (없으면 한국어 기본)
    final String name = item['name'][currentLang] ?? item['name']['ko'];
    final String desc = item['description'][currentLang] ?? item['description']['ko'];
    final int priceKrw = item['priceKrw'];

    // 대만 달러 환산 및 반올림 소수점 제거
    final int priceNtd = (priceKrw * exchangeRate).round();

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 메뉴 이미지 대용 아이콘 플레이스홀더 (나중에 이미지 URL로 대체 가능)
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.restaurant, color: AppTheme.primaryBrown, size: 40),
            ),
            const SizedBox(width: 16),
            // 메뉴 정보
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryBrown),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    desc,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '₩ ${priceKrw.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                        style: const TextStyle(fontSize: 15, color: Colors.grey),
                      ),
                      Text(
                        'NT\$ $priceNtd',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.accentGold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}