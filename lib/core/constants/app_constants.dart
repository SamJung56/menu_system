class AppConstants {
  // 영업 정보
  static const String opDays = "월~일 (Mon~Sun)";
  static const String opHours = "11:30 ~ 22:00";
  static const String breakTime = "15:00 ~ 17:00";
  static const String lastOrder = "21:00";
  static const String locationCoords = "25.0421, 121.5354"; // 성수동 혹은 대만 매장 좌표 예시

  // UI 정적 텍스트 다국어 맵
  static const Map<String, Map<String, String>> localizedText = {
    'ko': {
      'home': '홈',
      'menu': '메뉴판',
      'reserve': '예약하기',
      'waiting': '당일 대기',
      'hours_info': '영업시간',
      'break_info': '브레이크 타임',
      'lo_info': '라스트 오더',
    },
    'zh': {
      'home': '首頁',
      'menu': '菜單',
      'reserve': '線上預約',
      'waiting': '當天候補',
      'hours_info': '營業時間',
      'break_info': '休息時間',
      'lo_info': '最後點餐',
    },
    'ja': {
      'home': 'ホーム',
      'menu': 'メニュー',
      'reserve': '事前予約',
      'waiting': '当日順番待ち',
      'hours_info': '営業時間',
      'break_info': '休憩時間',
      'lo_info': 'ラストオーダー',
    },
    'en': {
      'home': 'Home',
      'menu': 'Menu',
      'reserve': 'Reservation',
      'waiting': 'Waitlist',
      'hours_info': 'Opening Hours',
      'break_info': 'Break Time',
      'lo_info': 'Last Order',
    },
  };
}