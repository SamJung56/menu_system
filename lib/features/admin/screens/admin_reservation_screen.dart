import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


// 고객 예약 정보 데이터 클래스
class ClientReservation {
  final String id;
  final String name;
  final int guests;
  final String time;
  final DateTime date;
  String status;
  final String notes;

  ClientReservation({
    required this.id,
    required this.name,
    required this.guests,
    required this.time,
    required this.date,
    required this.status,
    required this.notes,
  });
}

class AdminReservationScreen extends StatefulWidget {
  final String currentLang;
  const AdminReservationScreen({super.key, this.currentLang = 'ko'});

  @override
  State<AdminReservationScreen> createState() => _AdminReservationScreenState();
}

class _AdminReservationScreenState extends State<AdminReservationScreen> {
  final Color primaryColor = const Color(0xFF1A1C2C);
  final Color accentColor = const Color(0xFFD4AF37);
  final String _apiBase = 'http://10.0.2.2:3000/api/reservations';
  DateTime _selectedDate = DateTime.now();
  bool _isLoading = false;

  List<ClientReservation> _customerReservations = [];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedDate = DateTime(now.year, now.month, now.day + 1); // ← 내일 날짜로 설정
    _fetchReservations();
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  // 1. 서버에서 예약 목록 불러오기 (GET)
  Future<void> _fetchReservations() async {
    setState(() => _isLoading = true);
    try {
      final dateStr = _formatDate(_selectedDate);
      final response = await http.get(Uri.parse('$_apiBase?date=$dateStr'));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        setState(() {
          _customerReservations = data.map((item) {
            return ClientReservation(
              id: item['id'].toString(),
              name: item['name'] ?? '',
              guests: item['guests'] is int ? item['guests'] : int.tryParse(item['guests'].toString()) ?? 1,
              time: item['time'] ?? '',
              date: DateTime.tryParse(item['date'].toString()) ?? _selectedDate,
              status: item['status'] ?? '대기중',
              notes: item['notes'] ?? '',
            );
          }).toList();
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('서버 연결 실패: server.js 실행 상태를 확인하세요.')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // 2. 서버에 예약 상태 변경 요청 (PATCH)
  Future<void> _updateReservationStatus(String id, String newStatus) async {
    try {
      final response = await http.patch(
        Uri.parse('$_apiBase/$id/status'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'status': newStatus}),
      );
      if (response.statusCode == 200) {
        _fetchReservations();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("상태가 '$newStatus'(으)로 변경되었습니다.")),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('상태 변경 중 오류가 발생했습니다.')),
        );
      }
    }
  }

 Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate.isBefore(tomorrow) ? tomorrow : _selectedDate,
      firstDate: tomorrow, // ← 당일 예약 불가 조건 통일
      lastDate: DateTime(now.year + 1, now.month, now.day),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
      _fetchReservations();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F7),
      appBar: AppBar(
        title: const Text('실시간 예약 관리 시스템', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: primaryColor,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            tooltip: '새로고침',
            onPressed: _fetchReservations,
          ),
        ],
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: ListTile(
                  leading: Icon(Icons.calendar_month, color: accentColor),
                  title: Text('조회 일자: ${_selectedDate.year}년 ${_selectedDate.month.toString().padLeft(2, '0')}월 ${_selectedDate.day.toString().padLeft(2, '0')}일'),
                  onTap: () => _pickDate(context),
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _customerReservations.isEmpty
                        ? const Center(child: Text('해당 날짜에 등록된 예약이 없습니다.'))
                        : ListView.separated(
                            itemCount: _customerReservations.length,
                            separatorBuilder: (context, index) => const Divider(height: 1),
                            itemBuilder: (context, index) => _buildReservationTile(_customerReservations[index]),
                          ),
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.add_circle, color: Colors.white),
                label: const Text('현장 수동 예약 추가하기'),
                style: ElevatedButton.styleFrom(backgroundColor: primaryColor, padding: const EdgeInsets.symmetric(vertical: 14)),
                onPressed: _showAddReservationDialog,
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReservationTile(ClientReservation reservation) {
    return ListTile(
      title: Text('${reservation.time} - ${reservation.name} (${reservation.guests}명) [${reservation.status}]'),
      subtitle: Text(reservation.notes.isEmpty ? '요청사항 없음' : '요청: ${reservation.notes}'),
      trailing: PopupMenuButton<String>(
        onSelected: (value) => _updateReservationStatus(reservation.id, value),
        itemBuilder: (context) => const [
          PopupMenuItem(value: '확정', child: Text('확정')),
          PopupMenuItem(value: '완료', child: Text('완료')),
          PopupMenuItem(value: '취소', child: Text('취소')),
        ],
      ),
    );
  }

  void _showAddReservationDialog() {
    final nameController = TextEditingController();
    final notesController = TextEditingController();
    TimeOfDay selectedTime = const TimeOfDay(hour: 18, minute: 0);
    int selectedGuests = 2;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text('현장 예약 추가'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(controller: nameController, decoration: const InputDecoration(labelText: '고객명')),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('예약 시간: ${selectedTime.format(context)}'),
                      trailing: const Icon(Icons.access_time),
                      onTap: () async {
                        final TimeOfDay? pickedTime = await showTimePicker(
                          context: context,
                          initialTime: selectedTime,
                          helpText: widget.currentLang == 'ko' ? '예약 시간 선택' : 'Select Time',
                        );
                        if (pickedTime != null) {
                          setStateDialog(() => selectedTime = pickedTime);
                        }
                      },
                    ),
                    DropdownButtonFormField<int>(
                      value: selectedGuests,
                      decoration: const InputDecoration(labelText: '인원수'),
                      items: List.generate(38, (i) => i + 1).map((val) {
                        return DropdownMenuItem(
                          value: val,
                          child: Text('$val${{'ko': '명', 'en': ' People', 'zh': '位', 'ja': '名'}[widget.currentLang]!}'),
                        );
                      }).toList(),
                      onChanged: (val) => setStateDialog(() => selectedGuests = val!),
                    ),
                    TextField(controller: notesController, decoration: const InputDecoration(labelText: '요청사항')),
                  ],
                ),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text('취소')),
                ElevatedButton(
                  onPressed: () async {
                    if (nameController.text.trim().isEmpty) return;
                    final formattedTime = '${selectedTime.hour.toString().padLeft(2, '0')}:${selectedTime.minute.toString().padLeft(2, '0')}';
                    try {
                      final response = await http.post(
                        Uri.parse(_apiBase),
                        headers: {'Content-Type': 'application/json'},
                        body: jsonEncode({
                          'name': nameController.text.trim(),
                          'guests': selectedGuests,
                          'time': formattedTime,
                          'date': _formatDate(_selectedDate),
                          'notes': notesController.text.trim(),
                          'status': '확정',
                        }),
                      );
                      if (response.statusCode == 201) {
                        if (mounted) Navigator.pop(context);
                        _fetchReservations();
                      }
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('예약 등록 실패: 서버 연결을 확인하세요.')),
                        );
                      }
                    }
                  },
                  child: const Text('등록'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}