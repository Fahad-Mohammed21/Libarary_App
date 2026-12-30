import 'package:flutter/material.dart';
import 'package:library_app/constants/app_colors.dart';
import 'package:library_app/constants/categories.dart';
import 'package:library_app/data/books.dart';
import 'add_book_page.dart';
import '../models/book.dart';
import '../widgets/book_card.dart';

class MyLibraryPage extends StatefulWidget {
  const MyLibraryPage({super.key});

  @override
  State<MyLibraryPage> createState() => _MyLibraryPageState();
}

class _MyLibraryPageState extends State<MyLibraryPage> {
  String _selectedCategory = "All";

  @override
  Widget build(BuildContext context) {
    final filteredBooks = books.where((book) {
      return _selectedCategory == 'All' || book.category == _selectedCategory;
    }).toList();
    return Scaffold(
      backgroundColor: Color(0xFFF3F6F5),
      appBar: AppBar(
        title: Text("My Library", style: TextStyle(fontSize: 17,
        fontWeight: FontWeight.w600)),
        backgroundColor:AppColors.background,
        foregroundColor:Colors.black,
        scrolledUnderElevation:0,
        centerTitle: false,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 44,
              padding: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: DropdownButton(
                value: _selectedCategory,
                isExpanded: true,
                underline: SizedBox(),
                items: categories.map((catrgory) {
                  return DropdownMenuItem(
                    value: catrgory,
                    child: Text(catrgory),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value!;
                  });
                },
              ),
            ),
            SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: filteredBooks.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        filteredBooks[index].isFavorite =
                            !filteredBooks[index].isFavorite;
                      });
                    },
                    child: BookCard(book: filteredBooks[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newBook = await Navigator.push<Book>(
            context,
            MaterialPageRoute(builder: (context) => const AddBookPage()),
          );
          if (newBook != null) {
            setState(() {
              books.add(newBook);
            });
          }
        },
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.text,
        child: const Icon(Icons.add),
      ),
    );
  }
}
