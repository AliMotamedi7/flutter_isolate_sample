import 'dart:convert';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_isolate_sample/constants/my_assets.dart';
import 'package:flutter_isolate_sample/models/movies.dart';
import 'package:flutter_isolate_sample/pages/home_page.dart';

mixin HomePageMixin on State<HomePage> {
  bool loading = false;
  List<Movie> movies = [];

  static Future<List<Movie>> parseMovies(String jsonString) async {
    final Map<String, dynamic> jsonData = jsonDecode(jsonString) as Map<String, dynamic>;
    final List<dynamic> moviesJson = jsonData['movies'] as List<dynamic>;
    final parsedMovies = moviesJson.map((json) => Movie.fromJson(json)).toList();
    for (int i = 0; i < parsedMovies.length ; i++) {
      log('Getting the movies...');
    }
    return parsedMovies;
  }

  Future<void> loadMoviesWithoutIsolate() async {
    setState(() => loading = true);
    final String jsonString = await rootBundle.loadString(MyAssets.movieJson);
    final List<Movie> parsedMovies = await parseMovies(jsonString);
    setState(() {
      loading = false;
      movies = parsedMovies;
    });
  }

  Future<void> loadMoviesWithIsolate() async {
    setState(() => loading = true);
    final String jsonString = await rootBundle.loadString(MyAssets.movieJson);
    final List<Movie> parsedMovies = await compute(parseMovies, jsonString);
    setState(() {
      loading = false;
      movies = parsedMovies;
    });
  }
}
