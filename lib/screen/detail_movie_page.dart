import 'package:flutter/material.dart';
import 'package:latihan_kuis_a/models/movie_model.dart';

class DetailMoviePage extends StatelessWidget {
  final MovieModel movie;

  const DetailMoviePage(this.movie, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Movie Detail',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        controller: ScrollController(),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                movie.imgUrl,
                width: double.infinity,
                height: 300,
                // fit: BoxFit.cover,
              ),
              const SizedBox(height: 16),
              Text(
                '${movie.title} (${movie.year})',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Directed by: ${movie.director}',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(movie.synopsis, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 8),
              Text(
                'Genre : ${movie.genre}',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                'Casts : ${movie.casts.join(', ')}',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.star, color: Colors.amber),
                  const SizedBox(width: 4),
                  Text(
                    'Rated: ${movie.rating.toStringAsFixed(1)}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {},
                child: const Text('Go to Wikipedia', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                  backgroundColor: const Color.fromARGB(255, 167, 167, 167),
                  foregroundColor: const Color.fromARGB(255, 34, 34, 34),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
