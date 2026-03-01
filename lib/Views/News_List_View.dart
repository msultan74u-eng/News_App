import 'package:flutter/material.dart';
import 'package:newsappui/Services/News_Service.dart';
import '../Models/Article_Model.dart';
import '../Widgets/Category_News_Tile.dart';

class NewsListView extends StatelessWidget {
  const NewsListView({super.key,required this.articles});


 final List<ArticleModel> articles;

  @override
  Widget build(BuildContext context) {
    return
        SliverList(
            delegate: SliverChildBuilderDelegate(childCount: articles.length, (
              context,
              index,
            ) {
              return NewsTile(articalModel: articles[index]);
            }),
          );
  }
}
