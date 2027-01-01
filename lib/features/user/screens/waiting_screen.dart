import 'package:flutter/material.dart';
import '../providers/waiting_provider.dart';
import '../widgets/waiting_status_box.dart';

class WaitingScreen extends StatefulWidget {
  final String currentLang;
  const WaitingScreen({super.key, required this.currentLang});

  @override
  State<WaitingScreen> createState() => _WaitingScreenState();
}

class _WaitingScreenState extends State<WaitingScreen> {
  // 간단히 로컬에서 Provider 인스턴스를 모방하여 관리 (또는 실제 provider/riverpod 연결 구조로 확장 가능)
  final WaitingProvider _waitingProvider = WaitingProvider();

  @override
  void initState() {
    super.initState();
    // 상태 변경 시 화면 리렌더링 등록
    _waitingProvider.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isKo = widget.currentLang == 'ko';

    return Scaffold(
      appBar: AppBar(
        title: Text(isKo ? '당일 번호표 발급' : 'Queue Management'),
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_waitingProvider.myWaitingNumber == null) ...[
                // 대기 신청 전 인터페이스
                const Icon(Icons.people_outline, size: 80, color: Colors.grey),
                const SizedBox(height: 16),
                Text(
                  isKo ? '현재 대기 중인 팀' : 'Current Waiting Teams',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                Text(
                  '${_waitingProvider.currentTotalWaiting} ${isKo ? '팀' : 'Teams'}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${isKo ? '예상 대기시간' : 'Estimated Wait'}: ~${_waitingProvider.getEstimatedTime(_waitingProvider.currentTotalWaiting)}${isKo ? '분' : ' mins'}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, color: Colors.blueGrey),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () => _waitingProvider.registerWaiting(),
                  style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 18)),
                  child: Text(isKo ? '대기 번호표 발행하기' : 'Get Waiting Ticket'),
                ),
              ] else ...[
                // 대기 신청 완료 후 현황판 노출
                Text(
                  isKo ? '원격 줄서기 접수 완료!' : 'Successfully Checked In!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
                ),
                const SizedBox(height: 24),
                WaitingStatusBox(
                  myNumber: _waitingProvider.myWaitingNumber!,
                  currentTurn: _waitingProvider.myCurrentTurn!,
                  estimatedTime: _waitingProvider.getEstimatedTime(_waitingProvider.myCurrentTurn!),
                  currentLang: widget.currentLang,
                  onRefresh: () => _waitingProvider.refreshStatus(),
                  onCancel: () {
                    _waitingProvider.cancelWaiting();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(isKo ? '대기가 취소되었습니다.' : 'Waiting has been canceled.')),
                    );
                  },
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}