import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_application/core/colors_manager.dart';

class HomeDrawer extends StatefulWidget {
   HomeDrawer({super.key,required this.onGoToHomeClicked});
  final void Function() onGoToHomeClicked;

  @override
  State<HomeDrawer> createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<HomeDrawer> {
  String currentTheme="Dark";
  String currentLanguage="English";
  bool isEnglishActive=true;

  bool giveVerse=true;

  @override
  Widget build(BuildContext context) {
    ThemeData theme=Theme.of(context);
    return Drawer(
      backgroundColor: theme.drawerTheme.backgroundColor,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 166.h,
            alignment: Alignment.center,
            color: ColorsManager.white,
            child: Text(
                "News App",
              style: GoogleFonts.inter(fontSize: 24.sp,fontWeight: FontWeight.bold,color: ColorsManager.black),
            ),
          ),
          SizedBox(height: 16.h,),
          Padding(
            padding:  REdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                InkWell(
                  onTap: (){
                    widget.onGoToHomeClicked();
                  },
                  child: Row(
                    children: [
                      Icon(Icons.home_outlined,color: ColorsManager.white,size: 30.sp,),
                      SizedBox(width: 8.w,),
                      Text(
                        "Go To Home",
                        style: GoogleFonts.inter(fontSize: 20.sp,fontWeight: FontWeight.bold,color: ColorsManager.white),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 24.h,),
                Divider(
                  color: ColorsManager.white,
                  height: 1.h,
                ),
                SizedBox(height: 24.h,),
                Row(
                  children: [
                    Icon(Icons.imagesearch_roller_outlined,color: ColorsManager.white,size: 30.sp,),
                    SizedBox(width: 8.w,),
                    Text(
                      "Theme",
                      style: GoogleFonts.inter(fontSize: 20.sp,fontWeight: FontWeight.bold,color: ColorsManager.white),
                    )


                  ],
                ),
                SizedBox(height: 16.h,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    children: [
                      Text(
                        currentTheme,
                        style:GoogleFonts.inter(fontSize: 24.sp,fontWeight: FontWeight.bold,color: ColorsManager.white)
                      ),
                      Spacer(),
                      Switch(value: giveVerse, onChanged: (value){
                        giveVerse=value;
                        if(value){
                          currentTheme="Dark";

                        }
                        else{
                          currentTheme="Light";

                        }
                        setState(() {

                        });
                      },inactiveThumbColor: Colors.amber,inactiveTrackColor: Colors.green)
                    ],
                  ),
                ),
                SizedBox(height: 24.h,),
                Divider(
                  color: ColorsManager.white,
                  height: 1.h,
                ),
                SizedBox(height: 24.h,),
                Row(
                  children: [
                    Icon(Icons.language,color: ColorsManager.white,size: 30.sp,),
                    SizedBox(width: 8.w,),
                    Text(
                      "Language",
                      style: GoogleFonts.inter(fontSize: 20.sp,fontWeight: FontWeight.bold,color: ColorsManager.white),
                    )


                  ],
                ),
                SizedBox(height: 16.h,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    children: [
                      Text(
                          currentLanguage,
                          style:GoogleFonts.inter(fontSize: 24.sp,fontWeight: FontWeight.bold,color: ColorsManager.white)
                      ),
                      Spacer(),
                      Switch(value: isEnglishActive, onChanged: (value){
                        isEnglishActive=value;
                        if(value){
                          currentLanguage="English";

                        }
                        else{
                          currentLanguage="Arabic";

                        }
                        setState(() {

                        });
                      },inactiveThumbColor: Colors.amber,inactiveTrackColor: Colors.green)
                    ],
                  ),
                ),







              ],
            ),
          )
        ],
      ),
    );
  }
}
