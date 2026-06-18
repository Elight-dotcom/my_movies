import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:my_movies/data/models/movie_detail_model.dart';

class TmdbApiDatasaource {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      headers: {
        'Authorization':
            'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI2OTQ4MzJlYjg0ZDRlZDM4NWE2NTE3M2UxNzVmZmY2MiIsIm5iZiI6MTc1MzUzODk3MS45ODgsInN1YiI6IjY4ODRlMTliMjBlNTFkNjFiNzI0NjQxMCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.eWoKFsWV4ciAAqRppbiP62ZCGEzZHcdsL2PzMJxbkKE',
        'accept': 'application/json',
      },
    ),
  );

  // Trending
  Future<List<MovieDetailModel>> fetchTrendingMovies() async {
    return _getMoviesFromEndpoint('/trending/movie/day');
  }

  // Popular
  Future<List<MovieDetailModel>> fetchPopularMovies() async {
    return _getMoviesFromEndpoint('/movie/popular');
  }

  // Top Rated
  Future<List<MovieDetailModel>> fetchTopRatedMovies() async {
    return _getMoviesFromEndpoint('/movie/top_rated');
  }

  // Upcoming
  Future<List<MovieDetailModel>> fetchUpcomingMovies() async {
    return _getMoviesFromEndpoint('/movie/upcoming');
  }

  Future<List<MovieDetailModel>> _getMoviesFromEndpoint(String endpoint) async {
    try {
      final response = await dio.get(endpoint);
      final List results = response.data['results'] ?? [];
      return results
          .map((movieJson) => MovieDetailModel.fromJson(movieJson))
          .toList();
    } catch (e) {
      debugPrint('Error fetching from $endpoint: $e');
      return [];
    }
  }
}
