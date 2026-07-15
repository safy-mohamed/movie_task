import 'package:flutter/material.dart';
import 'package:second_task/models/movie_model.dart';

class DetailsScreen extends StatelessWidget {
  final MovieModel movie;

  const DetailsScreen({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            movie.image,
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              movie.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  'Rating: ${movie.rating}',
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(width: 20),
                Text(
                  'Year: ${movie.year}',
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(width: 20),
                Text(
                  'Duration: ${movie.duration}',
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      )
    );
  }
}
