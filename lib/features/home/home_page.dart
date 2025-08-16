import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_project_app/utils/app_imports.dart';
import 'package:test_project_app/widgets/custom_fab.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(AppConsts.appName),
        backgroundColor: AppColors.primary,
      ),
      floatingActionButton: const CustomFAB(),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            Expanded(
              child: GridView.count(
                crossAxisCount: 4,
                mainAxisSpacing: 10.h,
                crossAxisSpacing: 10.w,
                children: [
                  _buildItem(AppImages.item1, 'Item One', AppFonts.poppins),
                  _buildItem(AppImages.item2, 'Item Two', AppFonts.roboto),
                  _buildItem(AppImages.item3, 'Item Three', AppFonts.cairo),
                  _buildItem(AppImages.item4, 'Item Four', AppFonts.tajawal),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(String image, String title, String font) {
    return Column(
      children: [
        Expanded(child: Image.asset(image)),
        SizedBox(height: 5.h),
        Text(title, style: TextStyle(fontFamily: font, fontSize: AppFontSizes.itemText)),
      ],
    );
  }
}
