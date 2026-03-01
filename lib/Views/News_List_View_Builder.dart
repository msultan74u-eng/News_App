

import 'package:flutter/material.dart';
import 'package:newsappui/Models/Category_Model.dart';
import 'package:newsappui/Models/Category_card_Modul.dart';

import '../Models/Article_Model.dart';
import '../Services/News_Service.dart';
import 'News_List_View.dart';

class NewsListViewBuilder extends StatefulWidget {
  const NewsListViewBuilder({super.key,required this .category});

  final String category;

  @override
  State<NewsListViewBuilder> createState() => _NewsListViewBuilderState();
}

class _NewsListViewBuilderState extends State<NewsListViewBuilder> {
  // List<ArticleModel> articles = [];
  // bool isLoading = true;


  var futureGetNews;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    NewsService service = NewsService();
    futureGetNews = service.getNews(widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
        future: futureGetNews,
        builder: (context, snapshot)
        {
          if(snapshot.hasData)
          {
            return NewsListView(articles: snapshot.data !);

          }
          else if(snapshot.hasError)
          {
            return SliverToBoxAdapter(child: Center(child: Text("No News Found")));
          }else
          {
            return SliverToBoxAdapter(child: Center(child: CircularProgressIndicator()));
          }
        }
    );

  }
}