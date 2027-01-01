import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/user/screens/user_home_screen.dart';
import 'features/admin/screens/admin_dashboard_screen.dart'; // 수정: 단순 홈에서 마스터 대시보드로 임포트 전환
import 'package:intl/date_symbol_data_local.dart';
import 'package:menu_system/features/staff/screens/staff_login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ko', null);
  runApp(const SeokgalbiApp());
}

class SeokgalbiApp extends StatefulWidget {
  const SeokgalbiApp({super.key});

  @override
  State<SeokgalbiApp> createState() => _SeokgalbiAppState();
}

class _SeokgalbiAppState extends State<SeokgalbiApp> {
  String _globalLanguage = 'ko';

  void _changeLanguage(String newLang) {
    setState(() {
      _globalLanguage = newLang;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '성수동 석갈비 통합 시스템',
      theme: AppTheme.lightTheme, // 핵심: 분리한 테마 적용
      home: RoleSelectionScreen(
        currentLang: _globalLanguage,
        onLanguageChanged: _changeLanguage,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class RoleSelectionScreen extends StatelessWidget {
  final String currentLang;
  final Function(String) onLanguageChanged;

  const RoleSelectionScreen({
    super.key,
    required this.currentLang,
    required this.onLanguageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('聖水洞 韓式炭香黃金猪排'),
        actions: [
          DropdownButton<String>(
            value: currentLang,
            dropdownColor: AppTheme.primaryBrown,
            icon: const Icon(Icons.language, color: Colors.white),
            underline: Container(),
            style: const TextStyle(color: Colors.white, fontSize: 16),
            onChanged: (String? newLang) {
              if (newLang != null) onLanguageChanged(newLang);
            },
            items: const [
              DropdownMenuItem(value: 'ko', child: Text('  한글 ')),
              DropdownMenuItem(value: 'zh', child: Text('  中文 ')),
              DropdownMenuItem(value: 'ja', child: Text('  日本語 ')),
              DropdownMenuItem(value: 'en', child: Text('  English ')),
            ],
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500), // constraints 내부로 이동
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                {
                  'ko': '방문 목적을 선택해주세요',
                  'en': 'Please select your purpose',
                  'zh': '請選擇您的訪問目的',
                  'ja': '訪問目的を選択してください',
                }[currentLang] ?? 'Please select your purpose',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primaryBrown),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                icon: const Icon(Icons.restaurant_menu),
                label: Text(
                  {
                    'ko': '고객 모드',
                    'en': 'Customer Mode',
                    'zh': '顧客模式',
                    'ja': '顧客モード',
                    }[currentLang] ?? 'Customer Mode',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primaryBrown),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => UserHomeScreen(currentLang: currentLang)),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                icon: const Icon(Icons.badge),
                label: Text(
                  {
                    'ko': '근무자 모드',
                    'en': 'Staff Mode',
                    'zh': '員工模式',
                    'ja': '従業員モード',
                  }[currentLang] ?? 'Staff Mode',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primaryBrown),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => StaffLoginScreen(currentLang: currentLang), // 👈 로그인 화면을 거쳐가도록!
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                icon: const Icon(Icons.admin_panel_settings),
                label: Text(
                  {
                'ko': '관리자 계정',
                'en': 'Admin Account',
                'zh': '管理員帳號',
                'ja': '管理者アカウント',
                }[currentLang] ?? 'Admin Account',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primaryBrown),
                ),

                onPressed: () {
                  // 1. 컨트롤러 선언하고
                  final TextEditingController passwordController = TextEditingController();

                  // 2. 팝업창을 띄우는 코드가 이 자리에 통째로 들어옵니다.
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text({
                        'ko': '관리자 인증',
                        'en': 'Admin Verification',
                        'zh': '管理員認證',
                        'ja': '管理者認証',
                      }[currentLang] ?? 'Admin Verification'),
                      content: TextField(
                        controller: passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: {
                            'ko': '비밀번호를 입력하세요',
                            'en': 'Enter password',
                            'zh': '請輸入密碼',
                            'ja': 'パスワードを入力してください',
                          }[currentLang] ?? 'Enter password',
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(currentLang == 'ko' ? '취소' : 'Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            if (passwordController.text == '1234') { // 🔒 비밀번호 설정
                              Navigator.pop(context); // 팝업 닫기

                              // 🚀 비밀번호가 맞으면 기존에 지웠던 화면 이동 로직이 여기서 실행됩니다!
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const AdminDashboardScreen()), // 👈 성우님의 실제 위젯 이름 매칭
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(currentLang == 'ko' ? '비밀번호가 틀렸습니다.' : 'Incorrect password.')),
                              );
                            }
                          },
                          child: Text(currentLang == 'ko' ? '확인' : 'OK'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}