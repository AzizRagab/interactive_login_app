import 'package:flutter/material.dart';
import 'package:test_project_app/features/login/login_page.dart';
import 'package:test_project_app/features/home/home_page.dart';
import 'package:test_project_app/features/notifications/notifications_page.dart';

class AppRoutes {
  static const String login = '/login';
  static const String home = '/home';
  static const String notifications = '/notifications';

  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginPage(),
    home: (context) => const HomePage(),
    notifications: (context) => const NotificationsPage(),
  };
}
