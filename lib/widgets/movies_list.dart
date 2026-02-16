import 'package:flutter/material.dart';
import 'package:flutter_isolate_sample/models/movies.dart';
import 'package:flutter_isolate_sample/widgets/movie_widget.dart';

class MoviesList extends StatelessWidget {
  const MoviesList({super.key, required this.movies});

  final List<Movie> movies;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      primary: false,
      shrinkWrap: true,
      itemCount: movies.length,
      padding: const EdgeInsets.all(20),
      itemBuilder: (context, index) => MovieWidget(movie: movies[index]),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 24,
        crossAxisSpacing: 16,
        childAspectRatio: 9 / 16,
      ),
    );
  }
}
