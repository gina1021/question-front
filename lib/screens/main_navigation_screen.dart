import 'package:flutter/material.dart';
import '../globals.dart';
import 'album_screen.dart';
import 'qna_screen.dart';
import 'home_screen.dart';
import 'calendar_screen.dart';
import 'shop_screen.dart';
import 'family_connect_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 2; // 홈 화면이 기본 선택
  
  // 탭 변경 메서드 (public)
  void changeTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  final List<Widget> _screens = [
    const AlbumScreen(),
    const QnAScreen(),
    const HomeScreen(),
    const CalendarScreen(),
    const ShopScreen(),
  ];

  @override
  void initState() {
    super.initState();
    // 전역 콜백 설정
    AppGlobals.onTabChanged = changeTab;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 상태 변경 시 UI 업데이트
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // 가족이 연결되지 않았으면 가족 연결 화면만 표시
    if (!AppGlobals.isFamilyConnected) {
      return const FamilyConnectScreen();
    }

    // 가족이 연결되었으면 네비게이션 바와 함께 화면 표시
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: const Color(0xFFFF7700),
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        elevation: 8,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.photo_library),
            label: '앨범',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.quiz),
            label: '질문대답',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '홈',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: '캘린더',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: '상점',
          ),
        ],
      ),
    );
  }
}
