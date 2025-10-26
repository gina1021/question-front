import 'package:flutter/material.dart';
import '../globals.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLogin = true;
  bool _keepLoggedIn = false;
  bool _obscurePassword = true;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F0), // 연한 베이지 배경
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                const SizedBox(height: 60),
                
                // 앱 로고/제목
                Column(
                  children: [
                    const Icon(
                      Icons.favorite,
                      size: 80,
                      color: AppGlobals.primaryColor,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Questioning',
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '부모와 자녀를 더 가깝게',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 60),
                
                // 로그인 폼
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // 이메일 입력 필드
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: _emailError != null ? Colors.red : AppGlobals.primaryDarkColor,
                                width: 1,
                              ),
                            ),
                            child: TextFormField(
                              controller: _emailController,
                              decoration: const InputDecoration(
                                hintText: '이메일 주소 또는 아이디',
                                hintStyle: TextStyle(color: Colors.grey, fontSize: 18),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                              ),
                              keyboardType: TextInputType.emailAddress,
                              onChanged: (value) {
                                setState(() {
                                  _emailError = null;
                                });
                              },
                            ),
                          ),
                          if (_emailError != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 8, left: 4),
                              child: Text(
                                _emailError!,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      
                      // 비밀번호 입력 필드
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: _passwordError != null ? Colors.red : AppGlobals.primaryDarkColor,
                                width: 1,
                              ),
                            ),
                            child: TextFormField(
                              controller: _passwordController,
                              decoration: InputDecoration(
                                hintText: '비밀번호',
                                hintStyle: const TextStyle(color: Colors.grey, fontSize: 18),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                                    color: Colors.grey,
                                    size: 20,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                              ),
                              obscureText: _obscurePassword,
                              onChanged: (value) {
                                setState(() {
                                  _passwordError = null;
                                });
                              },
                            ),
                          ),
                          if (_passwordError != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 8, left: 4),
                              child: Text(
                                _passwordError!,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      
                      // 로그인 상태 유지 체크박스
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _keepLoggedIn = !_keepLoggedIn;
                              });
                            },
                            child: Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                color: _keepLoggedIn ? AppGlobals.primaryColor : Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: AppGlobals.primaryColor,
                                  width: 2,
                                ),
                              ),
                              child: _keepLoggedIn
                                  ? const Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 14,
                                    )
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            '로그인 상태 유지',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      
                      // 로그인 버튼
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _handleSubmit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppGlobals.primaryColor,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            _isLogin ? '로그인하기' : '회원가입',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      
                      // 계정 관리 링크
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildLink('아이디 찾기'),
                          _buildDivider(),
                          _buildLink('비밀번호 찾기'),
                          _buildDivider(),
                          _buildLink('회원가입'),
                        ],
                      ),
                      const SizedBox(height: 40),
                      
                      // SNS 로그인 구분선
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 1,
                              color: Colors.grey[300],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              'SNS 계정으로 로그인하기',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              height: 1,
                              color: Colors.grey[300],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      
                      // SNS 로그인 버튼들
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildSocialButton(
                            '카카오',
                            const Color(0xFFFFEB3B),
                            Icons.chat,
                          ),
                          _buildSocialButton(
                            '구글',
                            Colors.white,
                            Icons.g_mobiledata,
                          ),
                          _buildSocialButton(
                            '네이버',
                            const Color(0xFF4CAF50),
                            Icons.circle,
                          ),
                          _buildSocialButton(
                            '애플',
                            Colors.black,
                            Icons.apple,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                
                // 로그인/회원가입 전환
                TextButton(
                  onPressed: () {
                    setState(() {
                      _isLogin = !_isLogin;
                    });
                  },
                  child: Text(
                    _isLogin 
                      ? '계정이 없으신가요? 회원가입'
                      : '이미 계정이 있으신가요? 로그인',
                    style: TextStyle(
                      color: AppGlobals.primaryColor,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLink(String text) {
    return GestureDetector(
      onTap: () {
        // TODO: 각 기능 구현
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$text 기능을 준비 중입니다')),
        );
      },
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 12,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 12,
      color: Colors.grey[400],
      margin: const EdgeInsets.symmetric(horizontal: 8),
    );
  }

  Widget _buildSocialButton(String name, Color color, IconData icon) {
    return GestureDetector(
      onTap: () {
        // TODO: SNS 로그인 구현
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$name 로그인 기능을 준비 중입니다')),
        );
      },
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: color == Colors.white ? Colors.black : Colors.white,
          size: 24,
        ),
      ),
    );
  }

  void _handleSubmit() {
    setState(() {
      _emailError = null;
      _passwordError = null;
    });

    bool hasError = false;

    // 이메일 검증
    if (_emailController.text.isEmpty) {
      setState(() {
        _emailError = '이메일을 입력해주세요';
      });
      hasError = true;
    } else if (!_emailController.text.contains('@')) {
      setState(() {
        _emailError = '올바른 이메일 형식이 아닙니다';
      });
      hasError = true;
    }

    // 비밀번호 검증
    if (_passwordController.text.isEmpty) {
      setState(() {
        _passwordError = '비밀번호를 입력해주세요';
      });
      hasError = true;
    } else if (_passwordController.text.length < 6) {
      setState(() {
        _passwordError = '비밀번호는 6자 이상이어야 합니다';
      });
      hasError = true;
    }

    if (!hasError) {
      // TODO: 실제 로그인/회원가입 로직 구현
      Navigator.pushReplacementNamed(context, '/main');
    }
  }
}