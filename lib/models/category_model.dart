import 'package:news_application/core/assets_manager.dart';

class CategoryModel{
  final String id;
  final String title;
  final String imagePath;
  CategoryModel({required this.id,required this.title,required this.imagePath});

   static List<CategoryModel> categories=[
    CategoryModel(id: "id", title: "General", imagePath: ImageAssets.general),
    CategoryModel(id: "id", title: "Business", imagePath: ImageAssets.business),
    CategoryModel(id: "id", title: "Entertainment", imagePath: ImageAssets.entertainment),
    CategoryModel(id: "id", title: "Health", imagePath: ImageAssets.health),
    CategoryModel(id: "id", title: "Science", imagePath: ImageAssets.science),
    CategoryModel(id: "id", title: "Technology", imagePath: ImageAssets.technology),
    CategoryModel(id: "id", title: "Sport", imagePath: ImageAssets.sport),

  ];
}