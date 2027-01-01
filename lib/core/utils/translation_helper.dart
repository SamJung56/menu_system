import '../constants/app_constants.dart';

class TranslationHelper {
  /// 공통 UI 텍스트를 가져오는 함수
  static String getTxt(String lang, String key) {
    return AppConstants.localizedText[lang]?[key] ?? AppConstants.localizedText['ko']![key]!;
  }

  /// 동적 맵 데이터(예: 메뉴 이름/설명 맵)에서 현재 언어에 맞는 값을 가져오는 함수
  static String getDynamicTxt(String lang, Map<String, dynamic> dynamicMap) {
    return dynamicMap[lang] ?? dynamicMap['ko'] ?? '';
  }
}