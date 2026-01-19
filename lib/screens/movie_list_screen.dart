import 'dart:io';
import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/movie.dart';
import 'add_edit_movie_screen.dart';

class MovieListScreen extends StatefulWidget {
  final Function(bool) toggleTheme;
  final bool isDarkMode;
  
  const MovieListScreen({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
  });
  
  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  List<Movie> movies = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    refreshMovies();
  }

  Future refreshMovies() async {
    setState(() => isLoading = true);
    movies = await DatabaseHelper.instance.getAllMovies();
    setState(() => isLoading = false);
  }

  void deleteMovie(int id) async {
    await DatabaseHelper.instance.deleteMovie(id);
    refreshMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Мини Кинопоиск'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => widget.toggleTheme(!widget.isDarkMode),
          ),
        ],
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : movies.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.movie_outlined, size: 80, color: Colors.grey),
                      SizedBox(height: 16),
                      Text(
                        'Нет фильмов в списке',
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    final movie = movies[index];
                    return Card(
                      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: ListTile(
                        leading: movie.imagePath != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  File(movie.imagePath!),
                                  width: 50,
                                  height: 75,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Container(
                                width: 50,
                                height: 75,
                                decoration: BoxDecoration(
                                  color: Colors.red[100],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(Icons.movie, color: Colors.red),
                              ),
                        title: Text(movie.title, style: TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('${movie.year} • ${movie.genre}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (movie.rating > 0)
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.amber[50],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.star, color: Colors.amber, size: 16),
                                    SizedBox(width: 4),
                                    Text('${movie.rating}'),
                                  ],
                                ),
                              ),
                            IconButton(
                              icon: Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => navigateToEditScreen(movie),
                            ),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () => deleteMovie(movie.id!),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: navigateToAddScreen,
        backgroundColor: Colors.red,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void navigateToAddScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddEditMovieScreen()),
    );
    refreshMovies();
  }

  void navigateToEditScreen(Movie movie) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddEditMovieScreen(movie: movie)),
    );
    refreshMovies();
  }
}