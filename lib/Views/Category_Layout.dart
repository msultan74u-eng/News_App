

import 'package:flutter/material.dart';
import 'package:newsappui/Models/Category_Model.dart';

import 'News_List_View_Builder.dart';

class CategoryLayout extends StatelessWidget {
  const CategoryLayout({super.key, required this.categoryName});
  final String categoryName;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [NewsListViewBuilder(category: categoryName,)],
      ),
    );
  }
}
