import 'package:flutter/material.dart';

enum AlbumItemType {
  qnaBlock,
  photo,
}

class AlbumItem {
  final String id;
  final AlbumItemType type;
  final String? question;
  final Map<String, String>? answers; // 사용자별 답변
  final String? photoPath;
  final int pageNumber;

  AlbumItem({
    required this.id,
    required this.type,
    this.question,
    this.answers,
    this.photoPath,
    required this.pageNumber,
  });

  AlbumItem copyWith({
    String? id,
    AlbumItemType? type,
    String? question,
    Map<String, String>? answers,
    String? photoPath,
    int? pageNumber,
  }) {
    return AlbumItem(
      id: id ?? this.id,
      type: type ?? this.type,
      question: question ?? this.question,
      answers: answers ?? this.answers,
      photoPath: photoPath ?? this.photoPath,
      pageNumber: pageNumber ?? this.pageNumber,
    );
  }
}
