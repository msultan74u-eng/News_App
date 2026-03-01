import 'package:dio/dio.dart';
import '../Models/Article_Model.dart';

class NewsService {

  final dio = Dio();

  Future<List<ArticleModel>> getNews(String category ) async {

  try{
    Response response = await dio.get('https://newsapi.org/v2/top-headlines?'
        'country=us&apiKey=c1cfe7cecb354e2e8d7e4d00512dc689&category=$category');
    Map<String, dynamic> jsonData = response.data;
    List<dynamic> articles = jsonData['articles'];
    List<ArticleModel> articleList = [];
    for (var article in articles) {
      ArticleModel articleModel = ArticleModel.fromJson(article);
      articleList.add(articleModel);
    }
    return  articleList;
  }
  catch(e){
    return [];
  }
  }



}

