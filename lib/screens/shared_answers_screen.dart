import 'package:flutter/material.dart';
import '../globals.dart';

class SharedAnswersScreen extends StatefulWidget {
  const SharedAnswersScreen({super.key});

  @override
  State<SharedAnswersScreen> createState() => _SharedAnswersScreenState();
}

class _SharedAnswersScreenState extends State<SharedAnswersScreen> {
  // TODO: 실제 데이터로 교체
  final List<Map<String, dynamic>> _sharedAnswers = [
    {
      'date': '2024-01-15',
      'question': '오늘 하루 중 가장 기억에 남는 순간은 언제였나요?',
      'myAnswer': '아침에 커피를 마시며 창밖을 바라보던 순간이었어요. 평범하지만 마음이 평화로웠습니다.',
      'familyAnswer': '아이가 학교에서 돌아와서 오늘 있었던 일을 들려주던 순간이 가장 기억에 남아요.',
      'category': '일상 대화',
    },
    {
      'date': '2024-01-14',
      'question': '가장 감사한 사람은 누구인가요?',
      'myAnswer': '항상 응원해주는 가족들이 가장 감사해요.',
      'familyAnswer': '매일 함께하는 가족이 가장 감사합니다.',
      'category': '감정 공유',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('과거 답변'),
        backgroundColor: AppGlobals.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: _sharedAnswers.isEmpty ? _buildEmptyState() : _buildAnswersList(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.history,
              size: 80,
              color: Colors.grey,
            ),
            const SizedBox(height: 24),
            Text(
              '아직 공유된 답변이 없어요',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '가족과 함께 답변을 완료하면\n여기서 서로의 답변을 확인할 수 있어요',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppGlobals.primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('홈으로 돌아가기'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnswersList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: _sharedAnswers.length,
      itemBuilder: (context, index) {
        final answer = _sharedAnswers[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 날짜와 카테고리
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _formatDate(answer['date']),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6B73FF).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        answer['category'],
                        style: const TextStyle(
                          color: Color(0xFF6B73FF),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                
                // 질문
                Text(
                  answer['question'],
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                
                // 내 답변
                _buildAnswerSection(
                  '나의 답변',
                  answer['myAnswer'],
                  Icons.person,
                  Colors.blue,
                ),
                const SizedBox(height: 12),
                
                // 가족 답변
                _buildAnswerSection(
                  '가족의 답변',
                  answer['familyAnswer'],
                  Icons.family_restroom,
                  Colors.green,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnswerSection(String title, String answer, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: color.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: color,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            answer,
            style: const TextStyle(
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String dateString) {
    final date = DateTime.parse(dateString);
    return '${date.month}월 ${date.day}일';
  }
}
