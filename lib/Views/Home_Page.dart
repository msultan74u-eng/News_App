import 'package:flutter/material.dart';
import 'package:newsappui/Models/Article_Model.dart';

import '../Models/Category_Model.dart';
import '../Services/News_Service.dart';
import '../Widgets/Category_List.dart';
import '../Widgets/Category_Card.dart';
import '../Widgets/Category_News_Tile.dart';
import 'News_List_View.dart';
import 'News_List_View_Builder.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo.shade500,
        elevation: 5,
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("News", style: TextStyle(color: Colors.white)),
            SizedBox(width: 7),
            Text("Cloud", style: TextStyle(color: Colors.orange.shade500)),
          ],
        ),
      ),
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(child: CategoryListView()),
          SliverToBoxAdapter(child: Divider(color: Colors.indigo.shade300)),
          NewsListViewBuilder(category: 'sports',),
        ],
      ),
    );
  }
}



///        API_KEY → c1cfe7cecb354e2e8d7e4d00512dc689
///        GET https://newsapi.org/v2/everything?q=sports&apiKey=c1cfe7cecb354e2e8d7e4d00512dc689
