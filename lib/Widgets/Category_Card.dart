import 'package:flutter/material.dart';
import 'package:newsappui/Views/Category_Layout.dart';

import '../Models/Category_Model.dart';
import '../Models/Category_card_Modul.dart';
import '../Services/News_Service.dart';
import '../Views/News_List_View_Builder.dart';
import 'Category_List.dart';

class CategoryCard extends StatelessWidget {
   CategoryCard({
    super.key,
    required this.category,
  });

  final CategoryModel category ;

  // NewsService newsService = NewsService();


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()
      {
        Navigator.of(context).push(MaterialPageRoute(builder: (context){
          return CategoryLayout(categoryName: category.id,);
        } ));
      },
      child: Container(
        margin: EdgeInsets.fromLTRB(12, 12, 0, 0),
        height: 100,
        width: 175,
        decoration: BoxDecoration(
          // color: Colors.indigo,
          image: DecorationImage(image: AssetImage(category.image), fit: BoxFit.fill),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.lime, width: 0.5),
        ),
        child: Center(
          child: Text(
            category.categoryName,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
      ),
    );
  }
}
