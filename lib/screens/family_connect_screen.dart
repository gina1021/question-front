import 'package:flutter/material.dart';
import '../globals.dart';

class FamilyConnectScreen extends StatefulWidget {
  const FamilyConnectScreen({super.key});

  @override
  State<FamilyConnectScreen> createState() => _FamilyConnectScreenState();
}

class _FamilyConnectScreenState extends State<FamilyConnectScreen> {
  final _codeController = TextEditingController();
  String _connectionCode = 'ABC123'; // TODO: 실제 코드 생성 로직
  bool _showConnectionForm = false;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _showConnectionForm ? _buildConnectionView() : _buildNotConnectedView(),
    );
  }

  Widget _buildNotConnectedView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.family_restroom,
              size: 100,
              color: AppGlobals.primaryColor,
            ),
            const SizedBox(height: 24),
            Text(
              '앗! 연결된 가족이 없어요! 가족을 연결해보아요!',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const SizedBox(height: 48),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  _showConnectionView();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppGlobals.primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  '가족 연결하기',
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
    );
  }

  void _showConnectionView() {
    setState(() {
      _showConnectionForm = true;
    });
  }

  Widget _buildConnectionView() {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F0), // 연한 베이지 배경
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 60),
              
              // 가족 코드 입력 필드
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppGlobals.primaryDarkColor,
                    width: 1,
                  ),
                ),
                child: TextField(
                  controller: _codeController,
                  decoration: const InputDecoration(
                    hintText: '가족 코드 입력',
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: 22,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.grey,
                      size: 32,
                    ),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              const SizedBox(height: 60),
              
              // 나의 코드 섹션
              Column(
                children: [
                  Text(
                    '나의 코드',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                      fontSize: 28
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '나의 코드를 가족에게 공유하고 연결하세요!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF9F7D6C),
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // 연결 코드 표시
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 20,
                    ),
                    // decoration: BoxDecoration(
                    //   color: Colors.white,
                    //   borderRadius: BorderRadius.circular(16),
                    //   border: Border.all(
                    //     color: AppGlobals.primaryColor,
                    //     width: 2,
                    //   ),
                    //   boxShadow: [
                    //     BoxShadow(
                    //       color: Colors.black.withOpacity(0.1),
                    //       blurRadius: 8,
                    //       offset: const Offset(0, 2),
                    //     ),
                    //   ],
                    // ),
                    child: Text(
                      _connectionCode,
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF766454),
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 48),
              
              // 연결하기 버튼
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _connectWithCode,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppGlobals.primaryColor,
                    foregroundColor: Colors.black87,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 4,
                  ),
                  child: const Text(
                    '연결하기',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }


  void _connectWithCode() {
    if (_codeController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('연결 코드를 입력해주세요')),
      );
      return;
    }
    
    // 전역 변수 업데이트
    AppGlobals.isFamilyConnected = true;
    AppGlobals.familyConnectionCode = _codeController.text;
    
    // TODO: 실제 연결 로직 (DB 저장 등)
    // 연결 완료 후 메인 네비게이션으로 이동 (상태 업데이트됨)
    Navigator.pushReplacementNamed(context, '/main');
  }

}