import 'package:flutter/material.dart';

class Movie {
  final String title;
  final String genre;
  final int year;
  final double rating;
  final String posterPath;
  final List<Color> gradientColors;

  const Movie({
    required this.title,
    required this.genre,
    required this.year,
    required this.rating,
    required this.posterPath,
    required this.gradientColors,
  });
}
