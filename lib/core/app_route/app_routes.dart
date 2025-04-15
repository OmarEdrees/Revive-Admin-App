import 'package:flutter/material.dart';
import 'package:revive_admin/core/app_route/route_names.dart';
import 'package:revive_admin/features/request_details/views/screens/request_details_screen.dart';
import 'package:revive_admin/features/requests/views/screens/requests_screen.dart';
import 'package:revive_admin/features/splash/views/screens/splash_screen.dart';

class AppRoutes {
  static Map<String, Widget Function(BuildContext)> routes =
      <String, WidgetBuilder>{
    RouteNames.splashScreen: (context) => const SplashScreen(),
    RouteNames.requestsScreen: (context) => const RequestsScreen(),
    RouteNames.requestDetailsScreen: (context) => const RequestDetailsScreen(),
  };
}
