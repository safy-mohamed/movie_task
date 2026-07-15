import 'package:flutter/material.dart';
import 'package:second_task/widgets/movie_list.dart';
import 'package:second_task/data/movie_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: ListView(
        children: [
          const SizedBox(height: 50),

          Image.asset(
            'assets/images/movieScreen.jpg',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          const SizedBox(height: 20),

          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/add');
            },
            child: Container(
              child: Text(
                "go to add screen",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),

          const SizedBox(height: 10),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "New Releases",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          MovieList(movies: newReleases),

          const SizedBox(height: 20),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              "Recommended",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          MovieList(movies: Recommended),
        ],
      ),
    );
  }
}
