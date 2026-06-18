import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:my_movies/data/models/movie_detail_model.dart';
import 'package:my_movies/data/models/user_profile_model.dart';

class TmdbApiDatasaource {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      headers: {
        'Authorization':
            'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI2OTQ4MzJlYjg0ZDRlZDM4NWE2NTE3M2UxNzVmZmY2MiIsIm5iZiI6MTc1MzUzODk3MS45ODgsInN1YiI6IjY4ODRlMTliMjBlNTFkNjFiNzI0NjQxMCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.eWoKFsWV4ciAAqRppbiP62ZCGEzZHcdsL2PzMJxbkKE',
        'accept': 'application/json',
      },
      queryParameters: {'include_adult': false},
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

  // Movie Detail
  Future<MovieDetailModel> fetchMovieDetail(int tmdbId) async {
    try {
      final response = await dio.get(
        '/movie/$tmdbId',
        queryParameters: {'append_to_response': 'credits'},
      );
      return MovieDetailModel.fromJson(response.data);
    } catch (e) {
      debugPrint('Error fetching movie detail for ID $tmdbId: $e');
      throw Exception('Failed to fetch movie detail');
    }
  }

  // Recomendation
  Future<List<MovieDetailModel>> fetchMovieRecommendation(int tmdbId) async {
    try {
      final response = await dio.get('/movie/$tmdbId/recommendations');
      final List results = response.data['results'] ?? [];
      return results
          .map((movieJson) => MovieDetailModel.fromJson(movieJson))
          .toList();
    } catch (e) {
      debugPrint('Error fetching movie recommendations for ID $tmdbId: $e');
      throw Exception('Failed to fetch movie recommendations');
    }
  }

  // Search
  Future<List<MovieDetailModel>> fetchSearchMovies(String query) async {
    try {
      final response = await dio.get(
        '/search/movie',
        queryParameters: {'query': query},
      );
      final List results = response.data['results'] ?? [];
      return results
          .map((movieJson) => MovieDetailModel.fromJson(movieJson))
          .toList();
    } catch (e) {
      debugPrint('Error fetching search movies: $e');
      throw Exception('Failed to fetch search movies');
    }
  }

  // --- AUTHENTICATION ENDPOINTS ---

  // Request Token
  Future<String> createRequestToken() async {
    try {
      final response = await dio.get('/authentication/token/new');
      if (response.data['success'] == true) {
        return response.data['request_token'] as String;
      }
      throw Exception('Failed to create request token');
    } catch (e) {
      debugPrint('Error creating request token: $e');
      throw Exception('Failed to create request token');
    }
  }

  // Validate Request Token
  Future<String> validateRequestToken({
    required String username,
    required String password,
    required String requestToken,
  }) async {
    try {
      final response = await dio.post(
        '/authentication/token/validate_with_login',
        data: {
          'username': username,
          'password': password,
          'request_token': requestToken,
        },
      );
      if (response.data['success'] == true) {
        return response.data['request_token'] as String;
      }
      throw Exception('Failed to validate request token');
    } catch (e) {
      debugPrint('Error validating request token: $e');
      throw Exception('Failed to validate request token');
    }
  }

  // Create Session ID
  Future<String> createSession(String requestToken) async {
    try {
      final response = await dio.post(
        '/authentication/session/new',
        data: {'request_token': requestToken},
      );
      if (response.data['success'] == true) {
        return response.data['session_id'] as String;
      }
      throw Exception('Failed to create session');
    } catch (e) {
      debugPrint('Error creating session: $e');
      throw Exception('Failed to create session');
    }
  }

  // Account Details
  Future<UserProfileModel> fetchAccountDetails(String sessionId) async {
    try {
      final response = await dio.get(
        '/account',
        queryParameters: {'session_id': sessionId},
      );
      return UserProfileModel.fromJson(response.data);
    } catch (e) {
      debugPrint('Error fetching account details: $e');
      throw Exception('Failed to fetch account details');
    }
  }

  // --- FAVORITE ENDPOINTS ---

  // Fetch Favorite Movies
  Future<List<MovieDetailModel>> fetchFavoriteMovies({
    required int accountId,
    required String sessionId,
  }) async {
    try {
      final response = await dio.get(
        '/account/$accountId/favorite/movies',
        queryParameters: {
          'session_id': sessionId,
          'sort_by': 'created_at.desc',
        },
      );
      final List results = response.data['results'] ?? [];
      return results
          .map((movieJson) => MovieDetailModel.fromJson(movieJson))
          .toList();
    } catch (e) {
      debugPrint('Error fetching favorite movies: $e');
      throw Exception('Failed to fetch favorite movies');
    }
  }

  // Toggle Favorite Status
  Future<void> toggleFavorite({
    required int accountId,
    required String sessionId,
    required int mediaId,
    required bool isFavorite,
  }) async {
    try {
      final response = await dio.post(
        '/account/$accountId/favorite',
        queryParameters: {'session_id': sessionId},
        data: {
          'media_type': 'movie',
          'media_id': mediaId,
          'favorite': isFavorite,
        },
      );
      if (response.data['success'] != true) {
        throw Exception('Failed to update favorite status');
      }
    } catch (e) {
      debugPrint('Error updating favorite status: $e');
      throw Exception('Failed to update favorite status');
    }
  }

  // Fetch Movie Status
  Future<bool> fetchMovieAccountState(int movieId, String sessionId) async {
    final response = await dio.get(
      '/movie/$movieId/account_states',
      queryParameters: {'session_id': sessionId},
    );

    if (response.statusCode == 200) {
      return response.data['favorite'] ?? false;
    }
    return false;
  }
}
