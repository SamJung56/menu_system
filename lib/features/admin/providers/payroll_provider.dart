import 'package:flutter/material.dart';

class PayrollProvider extends ChangeNotifier {
  // 모의 직원 급여/정산 데이터베이스 정보
  final List<Map<String, dynamic>> _staffPayoutData = [
    {'name': '정성우', 'hours': 32, 'hourlyWage': 10000, 'total': 320000},
    {'name': '김알바', 'hours': 15, 'hourlyWage': 10000, 'total': 150000},
    {'name': '이매니저', 'hours': 45, 'hourlyWage': 13000, 'total': 585000},
  ];

  // ★ 핵심: 화면단이 'staffPayrollList'를 호출하므로 Getter 이름을 매칭해 줍니다.
  List<Map<String, dynamic>> get staffPayrollList => _staffPayoutData;

  // 원격 승인 시 시간 추가 반영 시뮬레이션
  void approveOvertime(String name, int extraHours) {
    for (var staff in _staffPayoutData) {
      if (staff['name'] == name) {
        staff['hours'] += extraHours;
        staff['total'] = staff['hours'] * staff['hourlyWage'];
        break;
      }
    }
    notifyListeners();
  }
}