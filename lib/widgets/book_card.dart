import 'package:flutter/material.dart';
import 'package:library_app/constants/app_colors.dart';

import '../models/book.dart';

class BookCard extends StatelessWidget {
  const BookCard({super.key,required this.book});
  final Book book;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 96,
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12)
      ),
      child: Stack(
        children: [Row(
          children: [
            Container(
              width: 52,
              height: 72,
              decoration: BoxDecoration(
                color: book.color,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            SizedBox(width: 12),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(book.author, style: TextStyle(fontSize: 14)),
                Text(
                  book.category,
                  style: TextStyle(fontSize: 12, color: AppColors.primary),
                ),
              ],
            ),
          ],
        ),
        Positioned(
          top: 0,
          right: 0,
          child: Icon(
              book.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: book.isFavorite ? Colors.red : Colors.grey,
            ),
        ),
        ],
      ),
    );
  }
}
