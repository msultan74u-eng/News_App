import 'package:flutter/material.dart';
import '../Models/Category_Model.dart';
import 'Category_Card.dart';

class CategoryListView extends StatelessWidget {
  const CategoryListView({super.key});

  final List<CategoryModel> categories = const [
    CategoryModel(
      id: 'business',
      image: 'assets/images/business.jpg',
      categoryName: 'Business',
    ),
    CategoryModel(
      id: 'technology',
      image: 'assets/images/techno.jpg',
      categoryName: 'Technology',
    ),
    CategoryModel(
      id: 'science',
      image: 'assets/images/science.jpg',
      categoryName: 'Science',
    ),
    CategoryModel(
      id: 'sports',
      image: 'assets/images/sports.jpg',
      categoryName: 'Sports',
    ),
    CategoryModel(
      id: 'entertainment',
      image: 'assets/images/entertainment.jpg',
      categoryName: ' Entertainment',
    ),
    CategoryModel(
      id: 'general',
      image: 'assets/images/general.jpg',
      categoryName: 'General',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return CategoryCard(category: categories[index]);
        },
      ),
    );
  }
}
