import 'package:flutter/material.dart';

class AttendanceProvider extends ChangeNotifier {
  bool _isClockedIn = false;
  DateTime? _clockInTime;
  DateTime? _clockOutTime;
  String _statusMessage = '출근 전입니다.';

  bool get isClockedIn => _isClockedIn;
  DateTime? get clockInTime => _clockInTime;
  DateTime? get clockOutTime => _clockOutTime;
  String get statusMessage => _statusMessage;

  // GPS 및 Wi-Fi 인증을 모방한 출근 로직 (대만/성수동 매장 반경 가정)
  Future<void> clockIn() async {
    _statusMessage = 'GPS 위치 확인 중...';
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800)); // 모의 네트워크 딜레이

    // 성공 가정 완료 처리
    _isClockedIn = true;
    _clockInTime = DateTime.now();
    _statusMessage = '출근 인증 완료 (매장 내부 확인)';
    notifyListeners();
  }

  // 퇴근 로직
  Future<void> clockOut() async {
    _statusMessage = '퇴근 처리 중...';
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    _isClockedIn = false;
    _clockOutTime = DateTime.now();
    _statusMessage = '퇴근 완료 (오늘도 수고하셨습니다!)';
    notifyListeners();
  }
}