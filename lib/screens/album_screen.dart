import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../globals.dart';
import '../models/album_item.dart';

class AlbumScreen extends StatefulWidget {
  const AlbumScreen({super.key});

  @override
  State<AlbumScreen> createState() => _AlbumScreenState();
}

class _AlbumScreenState extends State<AlbumScreen> {
  int _currentPage = 0;
  String _userName = '김아무개';

  @override
  void initState() {
    super.initState();
    print('🔍 [앨범 스크린 접근] initState 호출');
    _initializeAlbum();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print('🔍 [앨범 스크린 접근] didChangeDependencies 호출');
    // 앨범 데이터가 변경되었을 때만 새로고침 (중복 초기화 방지)
    if (AppGlobals.albumPages.isEmpty) {
      print('🔍 [앨범 스크린 접근] AppGlobals.albumPages가 비어있음 - 초기화 실행');
      _initializeAlbum();
    } else {
      print('🔍 [앨범 스크린 접근] AppGlobals.albumPages가 존재함 - 현재 상태 출력');
      _debugCurrentPage();
    }
  }

  void _initializeAlbum() {
    // AppGlobals.albumPages가 이미 있으면 초기화하지 않음
    if (AppGlobals.albumPages.isNotEmpty) {
      print('🔍 [앨범 스크린 접근] AppGlobals.albumPages가 이미 존재함 - 초기화 스킵');
      _debugCurrentPage();
      return;
    }

    print('🔍 [앨범 스크린 접근] AppGlobals.albumPages 초기화 시작');
    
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
    
    print('🔍 [앨범 스크린 접근] 초기화 완료 - 총 ${AppGlobals.albumPages.length}페이지');
    _debugCurrentPage();
  }

  // 현재 페이지 디버깅 출력
  void _debugCurrentPage() {
    print('📄 [페이지 디버깅] 현재 페이지: ${_currentPage + 1}/${AppGlobals.albumPages.length}');
    
    if (_currentPage < AppGlobals.albumPages.length) {
      int itemCount = AppGlobals.albumPages[_currentPage].where((item) => item != null).length;
      print('📄 [페이지 디버깅] 현재 페이지 아이템 개수: $itemCount/6');
      
      for (int i = 0; i < AppGlobals.albumPages[_currentPage].length; i++) {
        if (AppGlobals.albumPages[_currentPage][i] != null) {
          print('📄 [페이지 디버깅] 칸 $i: ${AppGlobals.albumPages[_currentPage][i]!['id']} (${AppGlobals.albumPages[_currentPage][i]!['type']})');
        } else {
          print('📄 [페이지 디버깅] 칸 $i: 비어있음');
        }
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F0),
      body: SafeArea(
        child: Column(
          children: [
            // 상단 헤더
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '$_userName 앨범',
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: _currentPage > 0 ? () {
                          setState(() {
                            _currentPage--;
                          });
                          print('📄 [페이지 변경] 이전 페이지로 이동: ${_currentPage + 1}');
                          _debugCurrentPage();
                        } : null,
                        icon: const Icon(Icons.chevron_left),
                      ),
                      Text(
                        '${_currentPage + 1} / ${AppGlobals.albumPages.length}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: _currentPage < AppGlobals.albumPages.length - 1 ? () {
                          setState(() {
                            _currentPage++;
                          });
                          print('📄 [페이지 변경] 다음 페이지로 이동: ${_currentPage + 1}');
                          _debugCurrentPage();
                        } : null,
                        icon: const Icon(Icons.chevron_right),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // 앨범 페이지
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: _buildAlbumPage(),
              ),
            ),
            
            // 하단 컨트롤
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: _addPhoto,
                    icon: const Icon(Icons.add_photo_alternate),
                    label: const Text('사진 추가'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppGlobals.primaryColor,
                      foregroundColor: Colors.black,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: _addPage,
                    icon: const Icon(Icons.add),
                    label: const Text('페이지 추가'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppGlobals.primaryColor,
                      foregroundColor: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlbumPage() {
    if (_currentPage >= AppGlobals.albumPages.length) return const SizedBox();
    
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.all(20),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.0,
        ),
        itemCount: 6, // 6칸 고정
        itemBuilder: (context, index) {
          // 해당 인덱스의 아이템 (null이면 빈 칸)
          Map<String, dynamic>? item = AppGlobals.albumPages[_currentPage][index];
          AlbumItem? albumItem = item != null ? AlbumItem(
            id: item['id'],
            type: item['type'] == 'qnaBlock' ? AlbumItemType.qnaBlock : AlbumItemType.photo,
            question: item['question'],
            answers: item['answers'] != null ? Map<String, String>.from(item['answers']) : null,
            photoPath: item['photoPath'],
            pageNumber: item['pageNumber'] ?? 0,
          ) : null;
          
          return _buildGridCell(albumItem, index);
        },
      ),
    );
  }

  Widget _buildGridCell(AlbumItem? item, int index) {
    return DragTarget<AlbumItem>(
      onAccept: (draggedItem) {
        setState(() {
          // 드래그된 아이템의 원래 위치 찾기
          int draggedIndex = -1;
          for (int i = 0; i < AppGlobals.albumPages[_currentPage].length; i++) {
            if (AppGlobals.albumPages[_currentPage][i] != null && 
                AppGlobals.albumPages[_currentPage][i]!['id'] == draggedItem.id) {
              draggedIndex = i;
              break;
            }
          }
          
          // 원본 위치 비우기 (A를 비움)
          if (draggedIndex != -1) {
            AppGlobals.albumPages[_currentPage][draggedIndex] = null;
          }
          
          // 타겟 위치에 아이템이 있으면 원본 위치로 이동 (교환)
          if (item != null) {
            AppGlobals.albumPages[_currentPage][draggedIndex] = {
              'id': item.id,
              'type': item.type == AlbumItemType.qnaBlock ? 'qnaBlock' : 'photo',
              'question': item.question,
              'answers': item.answers,
              'photoPath': item.photoPath,
              'pageNumber': _currentPage,
            };
          }
          
          // 드래그된 아이템을 타겟 위치에 배치 (B를 A의 아이템으로 채움)
          AppGlobals.albumPages[_currentPage][index] = {
            'id': draggedItem.id,
            'type': draggedItem.type == AlbumItemType.qnaBlock ? 'qnaBlock' : 'photo',
            'question': draggedItem.question,
            'answers': draggedItem.answers,
            'photoPath': draggedItem.photoPath,
            'pageNumber': _currentPage,
          };
        });
      },
      builder: (context, candidateData, rejectedData) {
        return GestureDetector(
          onTap: () {
            if (item != null) {
              _showItemDetail(item);
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: item != null ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Colors.transparent,
                width: 1,
              ),
              // boxShadow: item != null ? [
              //   BoxShadow(
              //     color: Colors.grey.withOpacity(0.2),
              //     spreadRadius: 1,
              //     blurRadius: 3,
              //     offset: const Offset(0, 1),
              //   ),
              // ] : null,
            ),
            child: item != null ? _buildDraggableGridItem(item) : _buildEmptyCell(),
          ),
        );
      },
    );
  }

  Widget _buildDraggableGridItem(AlbumItem item) {
    if (item.type == AlbumItemType.qnaBlock) {
      return Draggable<AlbumItem>(
        data: item,
        feedback: Material(
          elevation: 8,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            width: 150,
            height: 150,
            child: _buildGridQnABlock(item),
          ),
        ),
        childWhenDragging: Opacity(
          opacity: 0.5,
          child: Container(
            width: 150,
            height: 150,
            child: _buildGridQnABlock(item),
          ),
        ),
        child: Container(
          width: 150,
          height: 150,
          child: _buildGridQnABlock(item),
        ),
      );
    } else {
      return _buildGridPhotoItem(item);
    }
  }


  Widget _buildGridQnABlock(AlbumItem item) {
    // 일차 계산 (item.id에서 추출)
    int dayNumber = 1;
    if (item.id.startsWith('qna_')) {
      String dayStr = item.id.substring(4); // 'qna_' 제거
      dayNumber = int.tryParse(dayStr) ?? 1;
      dayNumber += 1; // 0-based에서 1-based로 변환
    }
    
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '#${dayNumber}일차',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: AppGlobals.primaryDarkColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Q. ${item.question}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.black87,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: item.answers!.entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 25,
                          child: Text(
                            entry.key,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        const SizedBox(width: 2),
                        Expanded(
                          child: Text(
                            entry.value,
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.black54,
                              height: 1.2,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGridPhotoItem(AlbumItem item) {
    return Draggable<AlbumItem>(
      data: item,
          feedback: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 150,
              height: 150,
              padding: const EdgeInsets.all(8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: item.photoPath != null && item.photoPath!.isNotEmpty
                    ? Image.file(
                        File(item.photoPath!),
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: const Icon(
                              Icons.broken_image,
                              size: 50,
                              color: Colors.grey,
                            ),
                          );
                        },
                      )
                    : Container(
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.image,
                          size: 50,
                          color: Colors.grey,
                        ),
                      ),
              ),
            ),
          ),
      childWhenDragging: Opacity(
        opacity: 0.5,
        child: Container(
          width: 150,
          height: 150,
          padding: const EdgeInsets.all(8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: item.photoPath != null && item.photoPath!.isNotEmpty
                ? Image.file(
                    File(item.photoPath!),
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.broken_image,
                          size: 50,
                          color: Colors.grey,
                        ),
                      );
                    },
                  )
                : Container(
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.image,
                      size: 50,
                      color: Colors.grey,
                    ),
                  ),
          ),
        ),
      ),
      child: Container(
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.all(8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: item.photoPath != null && item.photoPath!.isNotEmpty
              ? Image.file(
                  File(item.photoPath!),
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Icon(
                        Icons.broken_image,
                        size: 50,
                        color: Colors.grey,
                      ),
                    );
                  },
                )
              : Container(
                  color: Colors.grey[300],
                  child: const Icon(
                    Icons.image,
                    size: 50,
                    color: Colors.grey,
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildEmptyCell() {
    return const Center(
      child: Icon(
        Icons.add,
        size: 30,
        color: Colors.transparent,
      ),
    );
  }

  void _showItemDetail(AlbumItem item) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: MediaQuery.of(context).size.height * 0.8,
          padding: const EdgeInsets.all(20),
          child: item.type == AlbumItemType.qnaBlock 
              ? _buildDetailQnABlock(item)
              : _buildDetailPhotoItem(item),
        ),
      ),
    );
  }

  Widget _buildDetailQnABlock(AlbumItem item) {
    // 일차 계산 (item.id에서 추출)
    int dayNumber = 1;
    if (item.id.startsWith('qna_')) {
      String dayStr = item.id.substring(4); // 'qna_' 제거
      dayNumber = int.tryParse(dayStr) ?? 1;
      dayNumber += 1; // 0-based에서 1-based로 변환
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '#${dayNumber}일차',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: AppGlobals.primaryColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Q. ${item.question}',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: item.answers!.entries.map((entry) {
                return Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.key,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        entry.value,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailPhotoItem(AlbumItem item) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: item.photoPath != null && item.photoPath!.isNotEmpty
                ? Image.file(
                    File(item.photoPath!),
                    fit: BoxFit.contain,
                    width: 300,
                    height: 300,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 300,
                        height: 300,
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.broken_image,
                          size: 100,
                          color: Colors.grey,
                        ),
                      );
                    },
                  )
                : Container(
                    width: 300,
                    height: 300,
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.image,
                      size: 100,
                      color: Colors.grey,
                    ),
                  ),
          ),
          const SizedBox(height: 20),
          Text(
            '사진',
            style: const TextStyle(
              fontSize: 18,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }




  void _addPhoto() async {
    try {
      // 이미지 선택기 생성
      final ImagePicker picker = ImagePicker();
      
      // 갤러리에서 이미지 선택
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        // 빈 칸 찾기
        bool added = false;
        for (int i = 0; i < 6; i++) {
          if (AppGlobals.albumPages[_currentPage][i] == null) {
            setState(() {
              AppGlobals.albumPages[_currentPage][i] = {
                'id': 'photo_${DateTime.now().millisecondsSinceEpoch}',
                'type': 'photo',
                'photoPath': image.path, // 실제 이미지 경로 저장
                'pageNumber': _currentPage,
              };
            });
            added = true;
            break;
          }
        }

        if (!added) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('현재 페이지가 가득 찼습니다. 새 페이지를 추가하거나 다른 페이지로 이동해주세요.'),
              backgroundColor: Colors.orange,
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('사진이 앨범에 추가되었습니다!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('사진 선택 중 오류가 발생했습니다: $e'),
          backgroundColor: Colors.red,
        ),
      );
      print('사진 선택 오류: $e');
    }
  }

  void _addPage() {
    setState(() {
      AppGlobals.albumPages.add(List<Map<String, dynamic>?>.filled(6, null));
    });
  }

}
