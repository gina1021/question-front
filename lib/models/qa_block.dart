import 'package:flutter/material.dart';

class QABlock {
  final int day;
  final String question;
  final Map<String, String> answers;
  final DateTime createdAt;

  QABlock({
    required this.day,
    required this.question,
    required this.answers,
    required this.createdAt,
  });

  // 샘플 데이터 생성
  static List<QABlock> getSampleData() {
    return [
      QABlock(
        day: 1,
        question: '오늘 하루 중 가장 기억에 남는 순간은 언제였나요?',
        answers: {
          '엄마': '동네에서 파는 떡볶이 아줌마 착함',
          '아빠': '그 초등학교 밑에 있는 돈까스 집 치돈이 좋아',
          '나': '친구들과 놀던 시간이 가장 좋았어요',
        },
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      QABlock(
        day: 2,
        question: '가장 좋아하는 음식은 무엇인가요?',
        answers: {
          '엄마': '김치찌개',
          '아빠': '불고기',
          '나': '피자',
        },
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      QABlock(
        day: 3,
        question: '가족에게 하고 싶은 말이 있다면 무엇인가요?',
        answers: {
          '엄마': '항상 건강하세요',
          '아빠': '고마워요',
          '나': '사랑해요',
        },
        createdAt: DateTime.now(),
      ),
    ];
  }
}

class AlbumItem {
  final String id;
  final Widget content;
  final int page;
  final int position; // 페이지 내에서의 위치
  final bool isQABlock;
  final QABlock? qaBlock;
  final String? imagePath;

  AlbumItem({
    required this.id,
    required this.content,
    required this.page,
    required this.position,
    required this.isQABlock,
    this.qaBlock,
    this.imagePath,
  });
}
