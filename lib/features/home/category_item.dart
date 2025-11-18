import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_application/core/colors_manager.dart';
import 'package:news_application/models/category_model.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.category,required this.onCategoryItemClicked});

  final CategoryModel category;
  final void Function(CategoryModel) onCategoryItemClicked;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        onCategoryItemClicked(category);
      },
      child: Stack(
        children:[
          ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: Image.asset(category.imagePath)),
          Center(child: Text(category.title,style: TextStyle(fontSize: 30,color: ColorsManager.white),))
        ]
      ),
    );
  }
}
