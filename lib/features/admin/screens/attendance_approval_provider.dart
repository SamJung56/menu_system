import 'package:flutter/material.dart';
import '../providers/payroll_provider.dart';
import '../widgets/staff_info_card.dart';

class AttendanceApprovalScreen extends StatefulWidget {
  const AttendanceApprovalScreen({super.key});

  @override
  State<AttendanceApprovalScreen> createState() => _AttendanceApprovalScreenState();
}

class _AttendanceApprovalScreenState extends State<AttendanceApprovalScreen> {
  final PayrollProvider _payrollProvider = PayrollProvider();

  @override
  void initState() {
    super.initState();
    _payrollProvider.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('근태 승인 및 마감 마스터')),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text('미정산 월간 아르바이트 급여 대장', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: // attendance_approval_screen.dart 내부의 ListView.builder 파트 수정

                ListView.builder(
                  itemCount: _payrollProvider.staffPayrollList.length,
                  itemBuilder: (context, index) {
                    final staff = _payrollProvider.staffPayrollList[index];

                    return StaffInfoCard(
                      data:staff,
                      onApprove: () {
                        // 승인 버튼 클릭 시 프로바이더의 연장 함수 시뮬레이션 호출 (예시: 2시간 연장)
                        _payrollProvider.approveOvertime(staff['name'], 2);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${staff['name']} 님의 초과 근무 승인 및 정산이 완료되었습니다.')),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}