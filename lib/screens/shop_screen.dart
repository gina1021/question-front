import 'dart:core';

import 'package:flutter/material.dart';
import '../globals.dart';
import 'shop_detail_screen.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  String _selectedCategory = '현질 상품';
  final List<String> _categories = ['현질 상품', '포인트 상품'];
  final TextEditingController _searchController = TextEditingController();

  // 샘플 상품 데이터
  final List<Map<String, dynamic>> _products = [
    // 현질 상품
    {
      'id': '1',
      'name': '묻다 세트',
      'price': 15000,
      'category': '현질 상품',
      'image': 'lib/images/set.png',
      'description': '가족 구성원 수에 맞는 질문 세트를 선택하세요. 2인부터 5인까지 다양한 구성으로 가족과의 소통을 도와드립니다.',
      'rating': 4.9,
      'reviews': 234,
      'currency': '원',
      'hasOptions': true,
      'options': [
        {'name': '2인 세트', 'price': 15000},
        {'name': '3인 세트', 'price': 20000},
        {'name': '4인 세트', 'price': 25000},
        {'name': '5인 세트', 'price': 30000},
      ],
    },
    {
      'id': '2',
      'name': '캘린더',
      'price': 12000,
      'category': '현질 상품',
      'image': 'lib/images/calendar.png',
      'description': '가족의 소중한 순간들을 기록하고 기억할 수 있는 특별한 캘린더. 매일매일 가족과의 추억을 담아보세요.',
      'rating': 4.8,
      'reviews': 156,
      'currency': '원',
      'hasOptions': false,
    },
    {
      'id': '3',
      'name': '키링',
      'price': 8000,
      'category': '현질 상품',
      'image': 'lib/images/keyring.png',
      'description': '가족의 사랑을 담은 특별한 키링. 언제나 가족을 생각할 수 있도록 도와드립니다.',
      'rating': 4.7,
      'reviews': 89,
      'currency': '원',
      'hasOptions': false,
    },
    {
      'id': '4',
      'name': '가족문답101',
      'price': 18000,
      'category': '현질 상품',
      'image': 'lib/images/md.png',
      'description': '101가지 질문으로 가족과의 깊이 있는 대화를 나눠보세요. 서로를 더 잘 알게 되는 특별한 시간을 선물합니다.',
      'rating': 4.9,
      'reviews': 312,
      'currency': '원',
      'hasOptions': false,
    },
  ];

  List<Map<String, dynamic>> get _filteredProducts {
    return _products.where((product) => product['category'] == _selectedCategory).toList();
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
                    '상점',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      // 장바구니 기능 (추후 구현)
                    },
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.black87,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),

            // 검색바
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: '상품을 검색해보세요',
                  prefixIcon: Icon(Icons.search),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 카테고리 탭
            Container(
              height: 40,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final isSelected = _selectedCategory == category;
                  
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppGlobals.primaryColor : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? AppGlobals.primaryColor : Colors.grey[300]!,
                        ),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black87,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // 상품 목록
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: _filteredProducts.length,
                itemBuilder: (context, index) {
                  final product = _filteredProducts[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ShopDetailScreen(product: product),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 상품 이미지
                          Expanded(
                            flex: 3,
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppGlobals.primaryColor.withOpacity(0.1),
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                              ),
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                child: Image.asset(
                                  product['image'],
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.image,
                                      size: 40,
                                      color: Colors.grey,
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                          
                          // 상품 정보
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product['name'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${product['price'].toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}${product['currency']}',
                                    style: TextStyle(
                                      color: AppGlobals.primaryColor,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.star, size: 14, color: Colors.amber),
                                      const SizedBox(width: 2),
                                      Text(
                                        '${product['rating']}',
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        '(${product['reviews']})',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}