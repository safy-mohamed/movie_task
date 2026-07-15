import 'package:flutter/material.dart';
import 'package:second_task/models/movie_model.dart';
import 'package:second_task/widgets/movie_card.dart';

class MovieList extends StatelessWidget {
  final List<MovieModel> movies;

  const MovieList({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return MovieCard(movie: movie);
        },
      ),
    );
  }
}
