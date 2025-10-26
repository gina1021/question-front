import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../globals.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _userName = '김아무개'; // 사용자 이름
  bool _isRecording = false; // 음성 녹음 상태
  final TextEditingController _emotionController = TextEditingController(); // 감정 텍스트 입력
  Color _emotionColor = Colors.grey; // 현재 감정 색상

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 화면이 다시 포커스될 때마다 상태 업데이트
    setState(() {});
  }

  @override
  void dispose() {
    _emotionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F0), // 베이지색 배경
      body: _buildConnectedView(),
    );
  }

  Widget _buildConnectedView() {
    return SafeArea(
      child: Column(
        children: [
          // 상단 햄버거 메뉴
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: _showMenu,
                  icon: const Icon(
                    Icons.menu,
                    size: 28,
                    color: AppGlobals.primaryColor,
                  ),
                ),
                Text(
                  'Questioning',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppGlobals.primaryColor,
                  ),
                ),
                const SizedBox(width: 48), // 햄버거 메뉴와 균형 맞추기
              ],
            ),
          ),
          
          // 메인 콘텐츠
          Expanded(
            child: Column(
              children: [
                // 일차 표시
                Text(
                  '${AppGlobals.currentDay}일차 기록',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                
                const SizedBox(height: 10),
                
                // 책 이미지와 사용자 이름
                GestureDetector(
                  onTap: () {
                    // 전역 콜백을 통해 앨범 탭으로 변경
                    if (AppGlobals.onTabChanged != null) {
                      AppGlobals.onTabChanged!(0); // 앨범 탭은 0번 인덱스
                    }
                  },
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      // 책 이미지
                      Image.asset(
                        'lib/images/cover.png',
                        width: 440,
                        height: 550,
                        fit: BoxFit.contain,
                      ),
                      // 사용자 이름
                      Positioned(
                        top: 100,
                        // left: 0,
                        // right: 0,
                        // bottom: 0,
                        child: Align(
                          alignment: Alignment.center,
                          // padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          // decoration: BoxDecoration(
                          //   color: Colors.transparent,
                          //   // borderRadius: BorderRadius.circular(8),
                          //   // border: Border.all(color: Colors.grey[300]!),
                          // ),
                          child: Text(
                            _userName,
                            style: const TextStyle(
                              fontSize: 44,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                // const SizedBox(height: 30),
                
                // 감정 표현 텍스트 입력과 음성 버튼
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // 감정 텍스트 입력
                    Expanded(
                      child: Column(
                        children: [
                          // 현재 감정 색상 표시
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: _emotionColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '현재 감정 색깔:',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          // 감정 텍스트 입력 필드
                          TextField(
                            controller: _emotionController,
                            decoration: InputDecoration(
                              hintText: '오늘의 감정을 표현해보세요...',
                              hintStyle: TextStyle(
                                color: Colors.grey[500],
                                fontSize: 14,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide: BorderSide(color: AppGlobals.primaryColor),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide: BorderSide(color: AppGlobals.primaryColor, width: 2),
                              ),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              filled: true,
                              fillColor: Colors.white,
                            ),
                            maxLines: 1,
                            onSubmitted: (value) {
                              if (value.trim().isNotEmpty) {
                                _recordEmotion(value.trim());
                              }
                            },
                          ),
                          const SizedBox(height: 8),
                          // 감정 전송 버튼
                          ElevatedButton(
                            onPressed: () {
                              if (_emotionController.text.trim().isNotEmpty) {
                                _recordEmotion(_emotionController.text.trim());
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('감정을 입력해주세요!'),
                                    backgroundColor: Colors.orange,
                                  ),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppGlobals.primaryColor,
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: const Text('감정 전송'),
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(width: 20),
                    
                    // 음성 버튼
                    _buildVoiceButton(),
                  ],
                ),
                
                // const SizedBox(height: 30),
                
                // 글씨 크기 조절
                // Column(
                //   children: [
                //     Container(
                //       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                //       decoration: BoxDecoration(
                //         color: AppGlobals.primaryColor.withOpacity(0.8),
                //         borderRadius: BorderRadius.circular(12),
                //       ),
                //       child: const Text(
                //         '글씨 크기 조절',
                //         style: TextStyle(
                //           fontSize: 12,
                //           fontWeight: FontWeight.bold,
                //           color: Colors.black87,
                //         ),
                //       ),
                //     ),
                //     const SizedBox(height: 16),
                //     Row(
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       children: [
                //         Text(
                //           '가',
                //           style: TextStyle(
                //             fontSize: 12,
                //             color: Colors.grey[600],
                //           ),
                //         ),
                //         const SizedBox(width: 16),
                //         SizedBox(
                //           width: 200,
                //           child: Slider(
                //             value: _fontSize,
                //             min: 0.0,
                //             max: 1.0,
                //             activeColor: AppGlobals.primaryColor,
                //             inactiveColor: AppGlobals.primaryColor.withOpacity(0.3),
                //             onChanged: (value) {
                //               setState(() {
                //                 _fontSize = value;
                //               });
                //             },
                //           ),
                //         ),
                //         const SizedBox(width: 16),
                //         Text(
                //           '가',
                //           style: TextStyle(
                //             fontSize: 16,
                //             color: Colors.grey[600],
                //           ),
                //         ),
                //       ],
                //     ),
                //   ],
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showMenu() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 메뉴 헤더
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              '메뉴',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            
            // 로그아웃 버튼
            ListTile(
              leading: const Icon(
                Icons.logout,
                color: Colors.red,
              ),
              title: const Text(
                '로그아웃',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                Navigator.pop(context); // 메뉴 닫기
                _logout();
              },
            ),
            
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  void _logout() {
    // 로그아웃 시 연결 상태 초기화
    AppGlobals.isFamilyConnected = false;
    AppGlobals.familyConnectionCode = '';
    AppGlobals.currentUserEmail = '';
    Navigator.pushReplacementNamed(context, '/login');
  }


  // 음성 버튼 위젯
  Widget _buildVoiceButton() {
    return GestureDetector(
      onTap: _toggleVoiceRecording,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _isRecording ? Colors.red : AppGlobals.primaryColor,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: (_isRecording ? Colors.red : AppGlobals.primaryColor).withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Icon(
          _isRecording ? Icons.stop : Icons.mic,
          size: 28,
          color: Colors.white,
        ),
      ),
    );
  }


  // 감정 기록
  void _recordEmotion(String emotion) async {
    try {
      // HTTP 요청 데이터
      final Map<String, dynamic> requestData = {
        'emotion': emotion,
      };

      // HTTP POST 요청
      final response = await http.post(
        Uri.parse('http://210.121.159.217:3002/mr/upload/emotion'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(requestData),
      );

      if (response.statusCode == 200) {
        // 서버 응답 파싱
        final Map<String, dynamic> responseData = json.decode(response.body);
        
        if (responseData['status'] == 'OK' && responseData['rgb'] != null) {
          // RGB 색상 업데이트
          final List<int> rgb = List<int>.from(responseData['rgb']);
          setState(() {
            _emotionColor = Color.fromRGBO(rgb[0], rgb[1], rgb[2], 1.0);
          });
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${responseData['emotion']} 감정이 서버에 기록되었습니다!'),
              backgroundColor: Colors.green,
            ),
          );
          print('감정 기록 성공: ${response.body}');
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('서버 응답 형식이 올바르지 않습니다.'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('감정 기록 실패: ${response.statusCode}'),
            backgroundColor: Colors.red,
          ),
        );
        print('감정 기록 실패: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('네트워크 오류: $e'),
          backgroundColor: Colors.red,
        ),
      );
      print('감정 기록 오류: $e');
    }
  }

  // 음성 녹음 토글
  void _toggleVoiceRecording() {
    setState(() {
      _isRecording = !_isRecording;
    });
    
    if (_isRecording) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('음성 녹음을 시작합니다...'),
          backgroundColor: Colors.red,
        ),
      );
      // TODO: 실제 음성 녹음 시작 로직 구현
    } else {
      // 녹음 중지 시 전송 확인 팝업
      _showVoiceSendDialog();
    }
  }

  // 음성 메시지 전송 확인 다이얼로그
  void _showVoiceSendDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('음성 메시지 전송'),
        content: const Text('녹음된 음성 메시지를 가족에게 전송할까요?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('음성 메시지가 취소되었습니다.'),
                  backgroundColor: Colors.grey,
                ),
              );
            },
            child: const Text('취소'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _sendVoiceMessage();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppGlobals.primaryColor,
              foregroundColor: Colors.black,
            ),
            child: const Text('전송하기'),
          ),
        ],
      ),
    );
  }

  // 음성 메시지 전송
  void _sendVoiceMessage() async {
    try {
      // HTTP 요청 데이터
      final Map<String, dynamic> requestData = {
        'sound': 'Hello, World!',
      };

      // HTTP POST 요청
      final response = await http.post(
        Uri.parse('http://210.121.159.217:3002/mr/upload/sound'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(requestData),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('음성 메시지가 서버에 전송되었습니다!'),
            backgroundColor: Colors.green,
          ),
        );
        print('음성 메시지 전송 성공: ${response.body}');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('음성 메시지 전송 실패: ${response.statusCode}'),
            backgroundColor: Colors.red,
          ),
        );
        print('음성 메시지 전송 실패: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('네트워크 오류: $e'),
          backgroundColor: Colors.red,
        ),
      );
      print('음성 메시지 전송 오류: $e');
    }
  }

}