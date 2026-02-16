import 'package:flutter/material.dart';
import 'package:flutter_isolate_sample/pages/home_page.dart';
import 'package:flutter_isolate_sample/pages/details_page.dart';

class Routes {
  const Routes._();

  static const String home = '/';
  static const String movieDetails = '/details';
}

Map<String, Widget Function(BuildContext)> get pages => {
  Routes.home: (context) => const HomePage(),
  Routes.movieDetails: (context) => const DetailsPage(),
};
