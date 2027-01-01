import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

String get _apiUrl {
    if (kIsWeb) return 'http://127.0.0.1:3000/api/reservations';
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:3000/api/reservations';
    }
    return 'http://127.0.0.1:3000/api/reservations';
  }

class ReservationScreen extends StatefulWidget {
  final String currentLang;
  const ReservationScreen({super.key, required this.currentLang});

  @override
  State<ReservationScreen> createState() => _ReservationScreenState();
}

class _ReservationScreenState extends State<ReservationScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  int _guests = 2;
  bool _isSubmitting = false;

  // 에뮬레이터용: http://10.0.2.2:3000 / 크롬 웹용: http://127.0.0.1:3000
  final String _apiUrl = 'http://127.0.0.1:3000/api/reservations';

  // 📅 기존의 'String _date'는 삭제하고, 이 DateTime 변수 하나로 통합 관리합니다.
  DateTime? _selectedDateTime;

  // 날짜와 시간을 순차적으로 선택하게 만드는 함수 (다국어 처리 반영)
  Future<void> _pickReservationDateTime(BuildContext context, bool isKo) async {
    final DateTime now = DateTime.now();
    final DateTime tomorrow = DateTime(now.year, now.month, now.day + 1);
    final DateTime maxFutureDate = DateTime(now.year + 1, now.month, now.day);

    // 1. [Step 1] 달력 띄우기
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: tomorrow,
      firstDate: tomorrow, // 당일 예약 불가능 조건
      lastDate: maxFutureDate,
      helpText: isKo ? '예약하실 날짜를 선택해주세요' : 'Select Reservation Date',
      confirmText: isKo ? '다음' : 'Next',
      cancelText: isKo ? '취소' : 'Cancel',
    );

    if (pickedDate == null) return;

    if(!context.mounted) return;

    // 2. [Step 2] 시계 띄우기
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 12, minute: 0),
      helpText: isKo
          ? '${DateFormat('yyyy년 MM월 dd일').format(pickedDate)} 예약 시간 선택'
          : 'Select Time for ${DateFormat('yyyy-MM-dd').format(pickedDate)}',
      confirmText: isKo ? '선택 완료' : 'OK',
      cancelText: isKo ? '이전으로' : 'Back',
    );

    if (pickedTime == null) return;

    if(!context.mounted) return;
    // 3. 결합 및 상태 업데이트
    setState(() {
      _selectedDateTime = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isKo = widget.currentLang == 'ko';

    // 선택된 날짜를 폼에 보여주기 위한 포맷터
    final String formattedDateTime = _selectedDateTime != null
        ? DateFormat(
        {
          'ko': 'yyyy년 MM월 dd일 a hh:mm',
          'en': 'yyyy-MM-dd a hh:mm',
          'zh': 'yyyy年 MM月 dd號 a hh:mm', // 중국어 권역에 맞는 포맷
          'ja': 'yyyy年 MM月 dd日 a hh:mm', // 일본어 권역에 맞는 포맷
        }[widget.currentLang] ?? 'yyyy-MM-dd HH:mm' // 기본값은 영어 포맷으로 방어
    ).format(_selectedDateTime!)
        : '';
    return Scaffold(
      appBar: AppBar(
        title: Text({
          'ko': '사전 예약 폼',
          'en': 'Reservation Form',
          'zh': '預約表單', // 대만(번체)
          'ja': '事前予約フォーム', // 일본어
        }[widget.currentLang] ?? 'Reservation Form'),
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. 예약자 성명 입력
                TextFormField(
                  decoration: InputDecoration(
                      labelText: {
                        'ko':'예약자 성명',
                        'en':'Full Name',
                        'zh':'預約人姓名',
                        'ja': '予約者氏名',
                      }[widget.currentLang] ?? 'Full Name',
                      border: const OutlineInputBorder()
                  ),
                  validator: (value) => (value == null || value.isEmpty)
                      ? {
                    'ko': '이름을 입력하세요',
                    'en': 'Please enter name',
                    'zh': '請輸入姓名',      // 대만(번체)
                    'ja': '氏名を入力してください', // 일본어
                  }[widget.currentLang] ?? 'Please enter name'
                      : null,
                  onSaved: (value) => _name = value ?? '',
                ),
                const SizedBox(height: 16),

                // 2. 방문 인원 선택
                DropdownButtonFormField<int>(
                  initialValue: _guests,
                  decoration: InputDecoration(
                      labelText: {
                      'ko': '방문 인원',
                      'en': 'Guests',
                      'zh': '預約人數',
                      'ja': 'ご来店人数',
                    }[widget.currentLang] ?? 'Guests',
                      border: const OutlineInputBorder()
                  ),
                  items: List.generate(38, (i) => DropdownMenuItem(
                      value: i + 1,
                    child: Text(
                        '${i + 1}' + ({
                          'ko': '명',
                          'en': ' People', // 💡 영어는 앞에 공백 한 칸!
                          'zh': '位',      // 대만(번체)
                          'ja': '名',      // 일본어
                        }[widget.currentLang] ?? ' People')
                    ),
                  )),
                  onChanged: (val) => setState(() => _guests = val ?? 2),
                ),
                const SizedBox(height: 16),

                // 3. 🛠️ 예약 날짜 및 시간 선택 피커 폼 (기존 TextFormField 수정)
                TextFormField(
                  controller: TextEditingController(text: formattedDateTime),
                  readOnly: true, // 사용자가 키보드로 직접 치는 것을 방지
                  onTap: () => _pickReservationDateTime(context, isKo), // 누르면 달력 팝업 실행
                  decoration: InputDecoration(
                    labelText: {
                      'ko': '예약 날짜 및 시간 선택',
                      'en': 'Select Date & Time',
                      'zh': '選擇預約日期與時間',
                      'ja': '予約日時選択',
                    }[widget.currentLang] ?? 'Select Date & Time',
                    border: const OutlineInputBorder(),
                    suffixIcon: const Icon(Icons.calendar_today), // 달력 아이콘 배치
                  ),
                  validator: (value) => (_selectedDateTime == null)
                      ? (isKo ? '일시를 선택해주세요 (당일 예약 불가)' : 'Please select date/time')
                      : null,
                ),
                const SizedBox(height: 30),

                // 4. 예약 신청 버튼
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                    onPressed: _isSubmitting
                      ? null
                      : () async {
                          if (_formKey.currentState!.validate()) {
                            _formKey.currentState!.save();
                            setState(() => _isSubmitting = true);

                            final dateStr = DateFormat('yyyy-MM-dd').format(_selectedDateTime!);
                            final timeStr = DateFormat('HH:mm').format(_selectedDateTime!);

                            try {
                              final response = await http.post(
                                Uri.parse(_apiUrl),
                                headers: {'Content-Type': 'application/json'},
                                body: jsonEncode({
                                  'name': _name.trim(),
                                  'guests': _guests,
                                  'time': timeStr,
                                  'date': dateStr,
                                  'notes': '',
                                  'status': '대기중',
                                }),
                              );

                              if (!context.mounted) return;

                              if (response.statusCode == 201) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      {
                                        'ko': '$_name님, $formattedDateTime에 예약이 성공적으로 완료되었습니다.',
                                        'en': 'Mr./Mrs. $_name, your reservation for $formattedDateTime is successfully completed.',
                                        'zh': '$_name先生/小姐，您的預約已於 $formattedDateTime 成功完成。',
                                        'ja': '$_name様、$formattedDateTimeのご予約が正常に完了しました。',
                                      }[widget.currentLang] ?? 'Mr./Mrs. $_name, your reservation for $formattedDateTime is successfully completed.',
                                    ),
                                  ),
                                );
                                Navigator.pop(context); // 이전 화면으로 이동
                              } else {
                                throw Exception('HTTP ${response.statusCode}');
                              }
                            } catch (e) {
     if (!context.mounted) return;
     ScaffoldMessenger.of(context).showSnackBar(
       SnackBar(
         content: Text('오류: $e'), // ← 실제 에러 원인 표시
       ),
     );
   } finally {
                              if (mounted) setState(() => _isSubmitting = false);
                            }
                          }
                        },
                  child: _isSubmitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          {
                            'ko': '예약 신청',
                            'en': 'Submit Reservation',
                            'zh': '提交預約',
                            'ja': '予約を確定',
                          }[widget.currentLang] ?? 'Submit Reservation',
                        ),
                    ),
                ],
            ),
          ),
        ),
      ),
    );
  }
}