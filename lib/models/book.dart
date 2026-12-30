import 'package:flutter/material.dart';

class Book {
  final String title;
  final String author;
  final String category;
  final Color color;
  bool isFavorite;

  Book({
    required this.title,
    required this.author,
    required this.category,
    required this.color,
    this.isFavorite = false,
  });
}
