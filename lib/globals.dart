import 'package:flutter/material.dart';

class AppGlobals {
  static bool isFamilyConnected = false;
  static String currentUserEmail = '';
  static String familyConnectionCode = '';
  static String todayQuestion = '오늘 하루 중 가장 기억에 남는 순간은 언제였나요?';
  
  // 일차 관련 변수들
  static int currentDay = 1;
  static bool hasAnsweredToday = false;
  static DateTime lastAnswerDate = DateTime.now();
  
  // 질문 리스트
  static final List<String> questions = [
    '오늘 하루 중 가장 기억에 남는 순간은 언제였나요?',
    '가장 좋아하는 음식은 무엇인가요?',
    '어릴 때 가장 좋아했던 장난감은 무엇인가요?',
    '가족과 함께 하고 싶은 일이 있다면 무엇인가요?',
    '오늘 가장 감사한 일은 무엇인가요?',
    '어릴 때 꿈이 무엇이었나요?',
    '가장 기억에 남는 생일은 언제인가요?',
    '가족에게 하고 싶은 말이 있다면 무엇인가요?',
    '오늘 가장 웃었던 순간은 언제인가요?',
    '가장 좋아하는 계절은 언제인가요?',
  ];
  
  // 가족 구성원 답변 상태 (실제로는 DB에서 관리)
  static Map<String, bool> familyAnswers = {
    '엄마': true,  // 이미 답변 완료
    '아빠': true,  // 이미 답변 완료
    '나': false,
  };
  
  // 앱 테마 색상
  static const Color primaryColor = Color(0xFFFFD6A5);
  static const Color primaryDarkColor = Color(0xFFCF7F38);
  
  // 네비게이션 탭 변경을 위한 콜백
  static Function(int)? onTabChanged;
  
  // 앨범 데이터 저장
  static List<Map<String, dynamic>> albumData = [];
  
  // 앨범 페이지 데이터 저장 (Map의 2차원 리스트, nullable)
  static List<List<Map<String, dynamic>?>> albumPages = [];
}
