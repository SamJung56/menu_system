import 'package:flutter/material.dart';
import 'package:menu_system/features/staff/screens/staff_home_screen.dart';

class StaffLoginScreen extends StatefulWidget {
  final String currentLang;
  const StaffLoginScreen({super.key, required this.currentLang});

  @override
  State<StaffLoginScreen> createState() => _StaffLoginScreenState();
}

class _StaffLoginScreenState extends State<StaffLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String _id = '';
  String _pw = '';

  @override
  Widget build(BuildContext context) {
    final String lang = widget.currentLang;

    return Scaffold(
      appBar: AppBar(
        title: Text({'ko': '직원 로그인', 'en': 'Staff Login', 'zh': '員工登入', 'ja': 'スタッフログイン'}[lang] ?? 'Staff Login'),
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400),
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. ID 입력창
                TextFormField(
                  decoration: InputDecoration(
                    labelText: {'ko': '직원 ID', 'en': 'Staff ID', 'zh': '員工 ID', 'ja': 'スタッフ ID'}[lang],
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) => (value == null || value.isEmpty)
                      ? ({'ko': 'ID를 입력하세요', 'en': 'Please enter ID'}[lang] ?? 'Please enter ID') : null,
                  onSaved: (value) => _id = value ?? '',
                ),
                const SizedBox(height: 16),

                // 2. PW 입력창
                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: {'ko': '비밀번호', 'en': 'Password', 'zh': '密碼', 'ja': 'パスワード'}[lang],
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) => (value == null || value.isEmpty)
                      ? ({'ko': '비밀번호를 입력하세요', 'en': 'Please enter password'}[lang] ?? 'Please enter password') : null,
                  onSaved: (value) => _pw = value ?? '',
                ),
                const SizedBox(height: 24),

                // 3. 로그인 버튼
                ElevatedButton(
                  style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();

                      // 🔒 지정된 직원 계정 정보 확인 (임시 테스트용)
                      if (_id == 'abcd' && _pw == '1234') {
                        // 🚀 로그인 성공 -> 직원 메인 화면으로 이동 (기존 화면 스택 지우고 이동)
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const StaffHomeScreen()), // 실제 스태프 메인 위젯으로 연결
                        );
                      } else {
                        // 로그인 실패 경고
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text({
                              'ko': '계정 정보가 올바르지 않습니다.',
                              'en': 'Invalid ID or Password.',
                              'zh': '帳號或密碼錯誤。',
                              'ja': 'IDまたはパスワードが 잘못되었습니다.',
                            }[lang] ?? 'Invalid ID or Password.'),
                          ),
                        );
                      }
                    }
                  },
                  child: Text({'ko': '로그인', 'en': 'Login', 'zh': '登入', 'ja': 'ログイン'}[lang] ?? 'Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}