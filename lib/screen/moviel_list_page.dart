import 'package:flutter/material.dart';
import 'package:latihan_kuis_a/models/movie_model.dart';
import 'package:latihan_kuis_a/screen/detail_movie_page.dart';
import 'package:latihan_kuis_a/screen/login_page.dart';

class MovieListPage extends StatefulWidget {
  final String username;
  const MovieListPage({super.key, required this.username});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  static final Set<int> _bookmarked = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Welcome, ${widget.username}',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: movieList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailMoviePage(movieList[index]),
                ),
              );
            },
            child: ListTile(
              leading: Image.network(
                movieList[index].imgUrl,
                width: 50,
                height: 75,
                fit: BoxFit.cover,
              ),
              title: Text(
                '${movieList[index].title} (${movieList[index].year})',
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movieList[index].genre),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      SizedBox(width: 4),
                      Text(
                        'rating/${movieList[index].rating.toStringAsFixed(1)}',
                      ),
                    ],
                  ),
                ],
              ),
              trailing: IconButton(
                icon: Icon(
                  _bookmarked.contains(index)
                      ? Icons.bookmark
                      : Icons.bookmark_border,
                  color: _bookmarked.contains(index) ? Colors.blue : null,
                ),
                onPressed: () {
                  setState(() {
                    if (_bookmarked.contains(index)) {
                      _bookmarked.remove(index);
                    } else {
                      _bookmarked.add(index);
                    }
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
