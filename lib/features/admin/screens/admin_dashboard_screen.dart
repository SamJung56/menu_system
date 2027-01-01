import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import 'inventory_screen.dart';
import 'scheduler_screen.dart';
import 'attendance_approval_provider.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('통합 HQ 관리자 대시보드')),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(16.0),
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              _buildMenuCard(context, '자재 물류 재고', Icons.inventory, const InventoryScreen()),
              _buildMenuCard(context, '근무 배치 스케줄러', Icons.edit_calendar, const SchedulerScreen()),
              _buildMenuCard(context, '출퇴근 승인 현황', Icons.fact_check, const AttendanceApprovalScreen()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, IconData icon, Widget targetScreen) {
    return InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => targetScreen)),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: AppTheme.primaryBrown),
            const SizedBox(height: 14),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.primaryBrown)),
          ],
        ),
      ),
    );
  }
}