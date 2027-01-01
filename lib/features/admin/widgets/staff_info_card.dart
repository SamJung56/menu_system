import 'package:flutter/material.dart';

class StaffInfoCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback onApprove;

  const StaffInfoCard({super.key, required this.data, required this.onApprove});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data['name'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('누적 근무 시간: ${data['hours']}시간'),
                Text('정산 예정 금액: ₩${data['total'].toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                    style: const TextStyle(color: Colors.brown, fontWeight: FontWeight.bold)),
              ],
            ),
            ElevatedButton(
              onPressed: onApprove,
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
              child: const Text('연장 2H 승인'),
            )
          ],
        ),
      ),
    );
  }
}