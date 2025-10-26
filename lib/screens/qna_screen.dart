import 'package:flutter/material.dart';
import '../globals.dart';

class QnAScreen extends StatefulWidget {
  const QnAScreen({super.key});

  @override
  State<QnAScreen> createState() => _QnAScreenState();
}

class _QnAScreenState extends State<QnAScreen> {
  final TextEditingController _answerController = TextEditingController();
  String _myAnswer = '';

  @override
  void dispose() {  
    _answerController.dispose();
    super.dispose();
  }

  // 부모님 답변 생성 함수
  Map<String, String> _generateParentAnswers(String question, String userAnswer) {
    // 질문에 따라 적절한 답변 생성
    List<String> momAnswers = [];
    List<String> dadAnswers = [];
    
    if (question.contains('좋아하는') || question.contains('즐겨')) {
      momAnswers = [
        '우리 아이가 좋아하는 걸 보니 엄마도 기뻐요 💕',
        '그런 걸 좋아하는구나! 엄마도 함께 해보고 싶어요',
        '우리 아이 취향이 정말 좋네요~',
        '엄마도 그걸 좋아해요! 공통점이 생겼네요',
      ];
      dadAnswers = [
        '아빠는 그거보다는... (다른 걸 추천) 😄',
        '그거? 아빠는 좀 다른 걸 선호하는데 ㅋㅋ',
        '우리 아이 취향이 아빠랑은 다르네! 재밌어',
        '그거 좋긴 한데... 아빠는 이게 더 좋아 ㅎㅎ',
      ];
    } else if (question.contains('기억') || question.contains('추억')) {
      momAnswers = [
        '그 순간이 정말 소중했죠. 엄마도 잊을 수 없어요',
        '우리 가족의 아름다운 추억이에요 💝',
        '그때가 지금 생각해도 따뜻해요',
        '그런 기억이 있어서 우리가 더 가까워진 것 같아요',
      ];
      dadAnswers = [
        '아빠는 그때... (다른 일로 바쁨) ㅋㅋㅋ',
        '그거? 아빠는 그때 다른 걸 하고 있었는데 😅',
        '우리 아이 기억력이 정말 좋네! 아빠는 까먹었는데',
        '그런 일이 있었나? 아빠는 기억이 안 나는데 ㅎㅎ',
      ];
    } else if (question.contains('하고 싶') || question.contains('원하는')) {
      momAnswers = [
        '그런 소망이 있다니 엄마가 도와드릴게요',
        '우리 아이 꿈을 응원해요! 화이팅! 💪',
        '그걸 할 수 있도록 엄마가 함께할게요',
        '정말 좋은 생각이에요. 엄마도 기대돼요',
      ];
      dadAnswers = [
        '그거? 아빠도 한번 해보고 싶었는데! 같이 해볼까?',
        '우리 아이가 그런 걸 하고 싶어하다니 신기하네 ㅋㅋ',
        '그거 하려면 아빠가 도와줄 수 있을 것 같은데?',
        '아빠도 그거에 관심 있었어! 같이 연구해보자',
      ];
    } else {
      // 기본 답변
      momAnswers = [
        '우리 아이 생각이 정말 좋네요',
        '엄마도 그렇게 생각해요',
        '정말 멋진 아이예요 💕',
        '우리 아이가 자라서 뿌듯해요',
      ];
      dadAnswers = [
        '아빠는 좀 다르게 생각하는데 ㅋㅋ',
        '우리 아이가 그런 생각을 하다니 신기해!',
        '아빠도 그런 적이 있었는데... (이야기 시작)',
        '그거? 아빠는 이렇게 생각해 ㅎㅎ',
      ];
    }
    
    // 랜덤하게 답변 선택
    momAnswers.shuffle();
    dadAnswers.shuffle();
    
    return {
      '엄마': momAnswers.first,
      '아빠': dadAnswers.first,
      '나': userAnswer,
    };
  }

  // 앨범 페이지 업데이트 함수
  void _updateAlbumPages() {
    // 페이지별로 분할 (한 페이지에 최대 6개 블록)
    AppGlobals.albumPages = [];
    for (int i = 0; i < AppGlobals.albumData.length; i += 6) {
      List<Map<String, dynamic>?> pageItems = List<Map<String, dynamic>?>.filled(6, null);
      List<Map<String, dynamic>> currentItems = AppGlobals.albumData.skip(i).take(6).toList();
      
      for (int j = 0; j < currentItems.length; j++) {
        pageItems[j] = {
          'id': currentItems[j]['id'],
          'type': 'qnaBlock',
          'question': currentItems[j]['question'],
          'answers': currentItems[j]['answers'],
          'pageNumber': AppGlobals.albumPages.length,
        };
      }
      AppGlobals.albumPages.add(pageItems);
    }

    // 빈 페이지가 없으면 빈 페이지 추가
    if (AppGlobals.albumPages.isEmpty) {
      AppGlobals.albumPages.add(List<Map<String, dynamic>?>.filled(6, null));
    }
  }

  void _submitAnswer() {
    if (_answerController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('답변을 입력해주세요'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // 내 답변 완료 처리
    setState(() {
      AppGlobals.familyAnswers['나'] = true;
      AppGlobals.hasAnsweredToday = true;
      _myAnswer = _answerController.text.trim();
    });

    // 앨범에 Q&A 추가
    String currentQuestion = AppGlobals.questions[AppGlobals.currentDay - 1];
    String userAnswer = _myAnswer;
    
    // 부모님 답변 생성
    Map<String, String> answers = _generateParentAnswers(currentQuestion, userAnswer);
    
    // 앨범 데이터에 추가
    AppGlobals.albumData.add({
      'id': 'qna_${AppGlobals.currentDay - 1}',
      'question': currentQuestion,
      'answers': answers,
      'day': AppGlobals.currentDay,
    });
    
    // 앨범 페이지 업데이트
    _updateAlbumPages();

    // 답변 입력 필드 초기화
    _answerController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('답변이 완료되었습니다!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F0),
      body: SafeArea(
        child: Column(
          children: [
            // 헤더
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '질문대답',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      // 설정 기능 (추후 구현)
                    },
                    icon: const Icon(
                      Icons.settings,
                      color: Colors.black87,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),

            // 메인 컨텐츠
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 일차 표시
                    Center(
                      child: Column(
                        children: [
                          Text(
                            '${AppGlobals.currentDay}일차 질문',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF8B4513),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            AppGlobals.todayQuestion,
                            style: const TextStyle(
                              fontSize: 18,
                              color: Color(0xFF8B4513),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // 기존 답변들 (항상 표시)
                    _buildAnswerBubble('엄마', '동네에서 파는 떡볶이 아줌마 착함'),
                    const SizedBox(height: 12),
                    _buildAnswerBubble('아빠', '그 초등학교 밑에 있는 돈까스 집 치돈이 좋아'),
                    
                    // 내가 답변한 경우 내 답변도 표시
                    if (AppGlobals.hasAnsweredToday && _myAnswer.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      _buildAnswerBubble('나', _myAnswer),
                    ],
                    
                    const SizedBox(height: 20),
                    

                    // 답변 입력 안내
                    if (!AppGlobals.hasAnsweredToday) ...[
                      Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: AppGlobals.primaryColor.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            '질문에 대한 답변을 입력해주세요.',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],

                    // 답변 입력 필드
                    if (!AppGlobals.hasAnsweredToday)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.grey[300]!),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            TextField(
                              controller: _answerController,
                              maxLines: 4,
                              decoration: const InputDecoration(
                                hintText: '나의 답변 입력하기',
                                border: InputBorder.none,
                                hintStyle: TextStyle(
                                  color: Color(0xFF8B4513),
                                  fontSize: 16,
                                ),
                                contentPadding: EdgeInsets.symmetric(vertical: 12),
                              ),
                              style: const TextStyle(
                                color: Color(0xFF8B4513),
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton(
                                onPressed: _submitAnswer,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppGlobals.primaryColor,
                                  foregroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 0,
                                ),
                                child: const Text(
                                  '답변 완료',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                    // 답변 완료 상태
                    if (AppGlobals.hasAnsweredToday) ...[
                      // 답변 완료 메시지
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.green.withOpacity(0.3)),
                        ),
                        child: const Column(
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: Colors.green,
                              size: 48,
                            ),
                            SizedBox(height: 8),
                            Text(
                              '오늘의 답변이 완료되었습니다!',
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '플로팅 버튼을 눌러 다음 일차로 넘어가세요.',
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // const SizedBox(height: 20),
                      // // 답변 완료 후에도 기존 답변들 표시
                      // _buildAnswerBubble('엄마', '동네에서 파는 떡볶이 아줌마 착함'),
                      // const SizedBox(height: 12),
                      // _buildAnswerBubble('아빠', '그 초등학교 밑에 있는 돈까스 집 치돈이 좋아'),
                      // const SizedBox(height: 12),
                      // _buildAnswerBubble('나', _myAnswer),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // 개발용 플로팅 버튼 - 답변 완료 후에만 표시
      floatingActionButton: AppGlobals.hasAnsweredToday
          ? FloatingActionButton(
              onPressed: () {
                setState(() {
                  AppGlobals.currentDay++;
                  AppGlobals.hasAnsweredToday = false;
                  AppGlobals.lastAnswerDate = DateTime.now();
                  
                  // 다음 질문으로 변경
                  if (AppGlobals.currentDay <= AppGlobals.questions.length) {
                    AppGlobals.todayQuestion = AppGlobals.questions[AppGlobals.currentDay - 1];
                  }
                  
                  // 모든 가족 답변 상태 초기화 (엄마, 아빠는 이미 답변 완료 상태로 유지)
                  AppGlobals.familyAnswers = {
                    '엄마': true,
                    '아빠': true,
                    '나': false,
                  };
                });
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${AppGlobals.currentDay}일차 질문이 시작됩니다!'),
                    backgroundColor: Colors.blue,
                  ),
                );
              },
              backgroundColor: AppGlobals.primaryColor,
              child: const Icon(
                Icons.arrow_forward,
                color: Colors.black,
              ),
            )
          : null,
    );
  }



  Widget _buildAnswerBubble(String name, String answer) {
    // 내가 답변하지 않았으면 다른 사람의 답변 내용을 숨김
    bool isMyAnswer = name == '나';
    bool shouldShowContent = isMyAnswer || AppGlobals.familyAnswers['나'] == true;
    // bool shouldShowContent = true;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: isMyAnswer ? [
          // 내 답변인 경우: 답변 버블이 먼저, 아바타가 나중에
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF8B4513),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppGlobals.primaryColor.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: shouldShowContent
                      ? Text(
                          answer,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                          ),
                        )
                      : Row(
                          children: [
                            const Icon(
                              Icons.lock,
                              size: 16,
                              color: Colors.white70,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              '내가 답변해야 다른 사람의 답변이 보입니다',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // 아바타
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppGlobals.primaryColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                name[0],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ] : [
          // 다른 사람 답변인 경우: 아바타가 먼저, 답변 버블이 나중에
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppGlobals.primaryColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                name[0],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // 이름과 답변
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF8B4513),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppGlobals.primaryColor.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: shouldShowContent
                      ? Text(
                          answer,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                          ),
                        )
                      : Row(
                          children: [
                            const Icon(
                              Icons.lock,
                              size: 16,
                              color: Colors.black,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              '내가 답변해야 다른 사람의 답변이 보입니다',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}