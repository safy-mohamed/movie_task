import 'package:flutter/material.dart';
import 'package:second_task/data/movie_data.dart';
import 'package:second_task/models/movie_model.dart';
import 'package:second_task/widgets/movie_card.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    rateController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Movie", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Text("Name", style: TextStyle(color: Colors.white)),
                SizedBox(width: 130),
                Text("Rate", style: TextStyle(color: Colors.white)),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: nameController,
                    style: const TextStyle(color: Colors.white),

                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Enter movie name",
                      labelStyle: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: rateController,
                    style: const TextStyle(color: Colors.white),

                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Enter movie rate",
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            const Text(
              "Description",
              style: const TextStyle(color: Colors.white),
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: descriptionController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Enter movie description",
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(height: 100),
                GestureDetector(
                  onTap: () {
                    print("Add Pressed");

                    MovieModel movie = MovieModel(
                      image: "assets/images/listimage.jpg",
                      title: nameController.text,
                      rating: double.parse(rateController.text),
                      year: "2000",
                      description: descriptionController.text,
                      duration: "duration",
                    );
                    setState(() {
                      newReleases.add(movie);
                    });
                  },
                  child: Container(
                    width: 70,
                    height: 70,
                    alignment: Alignment.center,
                    color: Colors.grey,
                    child: const Text(
                      "Add",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Added",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: newReleases.length,
                itemBuilder: (context, index) {
                  return MovieCard(
                    movie: newReleases[index],
                    onBookmarkPressed: () {
                      setState(() {
                        if (!favourites.contains(newReleases[index])) {
                          favourites.add(newReleases[index]);
                        }
                      });
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Favourite",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: favourites.length,
                itemBuilder: (context, index) {
                  return MovieCard(movie: favourites[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
