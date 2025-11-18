import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../models/category_model.dart';
import '../category_item.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key,required this.onCategoryItemClicked});
  final void Function(CategoryModel) onCategoryItemClicked;

  @override
  Widget build(BuildContext context) {
    var currentTheme=Theme.of(context);

    return Column(
      children: [
        Text("Good Morning\nHere is Some News For You",style: currentTheme.textTheme.titleMedium,),
        SizedBox(height: 16.h,),
        Expanded(child: ListView.separated(
            padding: EdgeInsets.all(8),
            itemBuilder: (context,index)=>CategoryItem(category: CategoryModel.categories[index],onCategoryItemClicked: onCategoryItemClicked,),
            separatorBuilder: (context,index)=>SizedBox(height: 16.h,),
            itemCount: CategoryModel.categories.length))
      ],
    );
  }
}
