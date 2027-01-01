import 'package:flutter/material.dart';
import '../../../core/utils/translation_helper.dart';
import '../widgets/menu_item_card.dart';

class MenuBoardScreen extends StatelessWidget {
  final String currentLang;
  const MenuBoardScreen({super.key, required this.currentLang});

  // 고정 환율 설정: 1 KRW = 0.024 NTD 가정 (비즈니스 요구에 맞춰 변경 가능)
  final double _exchangeRate = 0.024;

  // 샘플 데이터셋 (이름과 설명을 다국어로 관리)
  final List<Map<String, dynamic>> _menuList = const [
    {
      'name': {'ko': '소석갈비 (250g)', 'zh': '牛肉石排骨 (250g)', 'ja': '牛ソッカルビ (250g)', 'en': 'Beef Seokgalbi (250g)'},
      'description': {
        'ko': '엄선된 소고기를 특제 양념에 재워 참숯 향을 가득 입힌 시그니처 메뉴입니다.',
        'zh': '選用優質牛肉浸泡在特製醬汁中，充滿炭火香氣的招牌菜單。',
        'ja': '厳選された牛肉を特製タレに漬け込み、炭火の香りをいっぱいにまとわせた看板メニュー。',
        'en': 'Signature beef marinated in special sauce and grilled with full charcoal aroma.'
      },
      'priceKrw': 28000
    },
    {
      'name': {'ko': '돼지석갈비 (250g)', 'zh': '豬肉石排骨 (250g)', 'ja': '豚ソッカルビ (250g)', 'en': 'Pork Seokgalbi (250g)'},
      'description': {
        'ko': '국산 돼지갈비를 부드럽게 숙성하여 남녀노소 누구나 즐기기 좋은 갈비입니다.',
        'zh': '熟成國產豬排骨, 肉質軟嫩, 男女老少皆宜。',
        'ja': '国産の豚カルビを柔らかく熟成させ、老若男女どなたでも楽しめるカルビ。',
        'en': 'Tenderly aged domestic pork ribs, perfect for everyone to enjoy.'
      },
      'priceKrw': 18000
    },
    {
      'name': {'ko': '물냉면', 'zh': '水冷麵', 'ja': '水冷麺', 'en': 'Mul-Naengmyeon (Cold Noodle)'},
      'description': {
        'ko': '살얼음이 동동 띄워진 깊고 깔끔한 육수의 전통 함흥식 물냉면입니다.',
        'zh': '帶 Island 冰渣的濃郁清爽高湯，傳統咸興式水冷麵。',
        'ja': 'シャーベット状の氷が浮かぶ、 깊고(深い)さっぱりとしたスープの伝統的な咸興式水冷麺。',
        'en': 'Traditional Hamhung-style cold noodles with deep and refreshing icy broth.'
      },
      'priceKrw': 9000
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(TranslationHelper.getTxt(currentLang, 'menu')),
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(16.0),
          child: ListView.builder(
            itemCount: _menuList.length,
            itemBuilder: (context, index) {
              return MenuItemCard(
                item: _menuList[index],
                currentLang: currentLang,
                exchangeRate: _exchangeRate,
              );
            },
          ),
        ),
      ),
    );
  }
}