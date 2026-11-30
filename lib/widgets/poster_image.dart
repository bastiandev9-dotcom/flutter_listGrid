import 'package:flutter/material.dart';

import '../models/movie.dart';

class PosterImage extends StatelessWidget {
  final Movie movie;
  final double? width;
  final double? height;
  final BoxFit fit;

  const PosterImage({
    super.key,
    required this.movie,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      movie.posterPath,
      width: width,
      height: height,
      fit: fit,
      filterQuality: FilterQuality.high,
      errorBuilder: (context, error, stackTrace) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: movie.gradientColors,
          ),
        ),
        child: Center(
          child: Icon(
            Icons.movie_creation_outlined,
            size: height != null && height! < 150 ? 24 : 48,
            color: Colors.white54,
          ),
        ),
      ),
    );
  }
}
