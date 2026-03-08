import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import 'movie_detail.dart';

// Variabel statis untuk bookmark
List<MovieModel> savedMovies = [];

class MovieListPage extends StatefulWidget {
  const MovieListPage({super.key});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Daftar Film'),
          backgroundColor: Colors.blue,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.movie), text: 'Semua Film'),
              Tab(icon: Icon(Icons.bookmark), text: 'Tersimpan'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildMovieList(movieList),
            _buildMovieList(savedMovies),
          ],
        ),
      ),
    );
  }

  Widget _buildMovieList(List<MovieModel> movies) {
    if (movies.isEmpty) {
      return const Center(
        child: Text('Belum ada film tersimpan'),
      );
    }

    return ListView.builder(
      itemCount: movies.length,
      itemBuilder: (context, index) {
        final movie = movies[index];
        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: Image.network(
              movie.imgUrl,
              width: 50,
              fit: BoxFit.cover,
            ),
            title: Text(movie.title),
            subtitle: Text('${movie.year} | ${movie.genre} | ⭐ ${movie.rating}'),
            trailing: IconButton(
              icon: Icon(
                savedMovies.contains(movie)
                    ? Icons.bookmark
                    : Icons.bookmark_border,
              ),
              onPressed: () {
                setState(() {
                  if (savedMovies.contains(movie)) {
                    savedMovies.remove(movie);
                  } else {
                    savedMovies.add(movie);
                  }
                });
              },
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieDetailPage(movie: movie),
                ),
              );
            },
          ),
        );
      },
    );
  }
}