import 'package:flutter/material.dart';
import 'package:test_project_app/utils/app_imports.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: AppColors.primary,
      ),
      body: Center(
        child: Text('No new notifications', style: TextStyle(fontSize: AppFontSizes.body)),
      ),
    );
  }
}
