import 'package:flutter/material.dart';

class WaitingProvider extends ChangeNotifier {
  // 샘플용 현재 총 대기 팀 수
  int _currentTotalWaiting = 4;

  // 내 번호표 정보 (null이면 아직 접수 안 함)
  int? _myWaitingNumber;
  int? _myCurrentTurn; // 내 앞에 남은 팀 수

  int get currentTotalWaiting => _currentTotalWaiting;
  int? get myWaitingNumber => _myWaitingNumber;
  int? get myCurrentTurn => _myCurrentTurn;

  // 예상 대기 시간 계산 (1팀당 대략 15분 소요 가정)
  int getEstimatedTime(int teams) {
    return teams * 15;
  }

  // 당일 대기 등록 기능
  void registerWaiting() {
    _myWaitingNumber = 100 + _currentTotalWaiting + 1; // 대기번호 105번 부여 예시
    _myCurrentTurn = _currentTotalWaiting;
    _currentTotalWaiting += 1;
    notifyListeners();
  }

  // 실시간 새로고침 시뮬레이션 (앞 팀이 빠지는 상황)
  void refreshStatus() {
    if (_myCurrentTurn != null && _myCurrentTurn! > 0) {
      _myCurrentTurn = _myCurrentTurn! - 1;
      if (_currentTotalWaiting > 0) _currentTotalWaiting -= 1;
    }
    notifyListeners();
  }

  // 대기 취소
  void cancelWaiting() {
    _myWaitingNumber = null;
    _myCurrentTurn = null;
    if (_currentTotalWaiting > 0) _currentTotalWaiting -= 1;
    notifyListeners();
  }
}