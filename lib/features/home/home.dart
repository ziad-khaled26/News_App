import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_application/features/home/categories_view/categoreis_view.dart';
import 'package:news_application/features/home/category_item.dart';
import 'package:news_application/features/home/home_drawer/home_drawer.dart';
import 'package:news_application/features/home/sources_view/sources_view.dart';
import 'package:news_application/models/category_model.dart';

class Home extends StatefulWidget {
  const Home({super.key});


  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String title="Home";
  late Widget homeView=CategoriesView(onCategoryItemClicked: changeHomeView);
  void changeHomeView(CategoryModel selectedCategory){
    setState(() {
      homeView=SourcesView(selectedCategory: selectedCategory,);
      title=selectedCategory.title;

    });
  }
  void showCategoriesView() {
    setState(() {
      homeView=CategoriesView(onCategoryItemClicked: changeHomeView);
      title="Home";

    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      drawer: HomeDrawer(onGoToHomeClicked: showCategoriesView),
      body:homeView,
    );







  }



}
