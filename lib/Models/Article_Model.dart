class ArticleModel {
  ArticleModel({
    required this.source,
    required this.image,
    required this.title,
    required this.subtitle,
  });

  final String? image;
  final String? title;
  final String? subtitle;
  final Source? source;


  factory ArticleModel.fromJson(json) {
    return ArticleModel(
      source: Source(id: json['source']['id'], name: json['source']['name'],),
      image: json['urlToImage'],
      title: json['title'] ,
      subtitle: json['description'] ,
    );

  }
  }

class Source {
  Source({required this.id, required this.name});

  final String? id;
  final String? name;
}
