import 'package:flutter/material.dart';

class InventoryProvider extends ChangeNotifier {
  // 초기 핵심 원자재 원부자재 리스트 맵 데이터
  final List<Map<String, dynamic>> _items = [
    {'id': '101', 'name': '소갈비 원육 (kg)', 'stock': 45, 'status': '적정'},
    {'id': '102', 'name': '돼지갈비 원육 (kg)', 'stock': 12, 'status': '부족'},
    {'id': '103', 'name': '냉면 메밀면 (팩)', 'stock': 80, 'status': '적정'},
    {'id': '104', 'name': '참숯 원탄 (box)', 'stock': 5, 'status': '부족'},
  ];

  List<Map<String, dynamic>> get items => _items;

  // 물류 재고 개수 조정 및 상태 업데이트 함수
  void updateStock(String id, int amount) {
    for (var item in _items) {
      if (item['id'] == id) {
        item['stock'] = (item['stock'] + amount).clamp(0, 999);
        item['status'] = item['stock'] <= 15 ? '부족' : '적정';
        break;
      }
    }
    notifyListeners();
  }
}