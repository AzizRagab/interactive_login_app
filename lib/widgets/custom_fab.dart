import 'package:flutter/material.dart';
import 'package:test_project_app/utils/app_imports.dart';

class CustomFAB extends StatelessWidget {
  const CustomFAB({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        Navigator.pushNamed(context, '/notifications');
      },
      backgroundColor: AppColors.cyan,
      child: const Icon(Icons.notifications),
    );
  }
}
