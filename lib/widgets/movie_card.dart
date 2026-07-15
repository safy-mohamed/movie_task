import 'package:flutter/material.dart';
import 'package:second_task/models/movie_model.dart';
import 'package:second_task/screens/details_screen.dart';
import 'package:second_task/data/movie_data.dart';

class MovieCard extends StatelessWidget {
  final MovieModel movie;
  final VoidCallback? onBookmarkPressed;
  const MovieCard({super.key, required this.movie, this.onBookmarkPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailsScreen(movie: movie)),
        );
      },
      child: Container(
        width: 110,
        margin: const EdgeInsets.only(right: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(movie.image, height: 170, width: 100),
                ),

                Positioned(
                  top: 8,
                  left: 1,
                  child: GestureDetector(
                    onTap: () {
                     onBookmarkPressed?.call();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(
                        Icons.bookmark,
                        color: Colors.amber,
                        size: 22,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 5),
            Text(
              movie.title,
              style: const TextStyle(fontSize: 16, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
