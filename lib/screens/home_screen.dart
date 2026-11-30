import 'package:flutter/material.dart';

import '../data/dummy_movies.dart';
import '../widgets/movie_grid_card.dart';
import '../widgets/movie_list_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isGridView = false;

  void _toggleView() {
    setState(() => _isGridView = !_isGridView);
  }

  void _showMovieDetail(BuildContext context, int index) {
    final movie = dummyMovies[index];
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('${movie.title} (${movie.year})')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FilmKu'),
        actions: [
          IconButton(
            icon: Icon(_isGridView ? Icons.view_list : Icons.grid_view),
            tooltip: _isGridView ? 'Tampilkan sebagai list' : 'Tampilkan sebagai grid',
            onPressed: _toggleView,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _isGridView
            ? GridView.builder(
                key: const ValueKey('grid'),
                padding: const EdgeInsets.all(8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                  childAspectRatio: 1.0,
                ),
                itemCount: dummyMovies.length,
                itemBuilder: (context, index) => MovieGridCard(
                  movie: dummyMovies[index],
                  onTap: () => _showMovieDetail(context, index),
                ),
              )
            : ListView.builder(
                key: const ValueKey('list'),
                padding: const EdgeInsets.symmetric(vertical: 4),
                itemCount: dummyMovies.length,
                itemBuilder: (context, index) => MovieListTile(
                  movie: dummyMovies[index],
                ),
              ),
      ),
    );
  }
}
