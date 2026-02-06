import 'package:ott_app/models/movie_model.dart';

/// Singleton service to manage watchlist state across the app
class WatchlistService {
  static final WatchlistService _instance = WatchlistService._internal();

  final List<int> _watchlistIds = []; // Store movie IDs in watchlist

  WatchlistService._internal();

  factory WatchlistService() {
    return _instance;
  }

  /// Add a movie to watchlist
  void addToWatchlist(Movie movie) {
    if (!_watchlistIds.contains(movie.id)) {
      _watchlistIds.add(movie.id);
    }
  }

  /// Remove a movie from watchlist
  void removeFromWatchlist(Movie movie) {
    _watchlistIds.remove(movie.id);
  }

  /// Check if a movie is in watchlist
  bool isInWatchlist(Movie movie) {
    return _watchlistIds.contains(movie.id);
  }

  /// Toggle watchlist status
  bool toggleWatchlist(Movie movie) {
    if (isInWatchlist(movie)) {
      removeFromWatchlist(movie);
      return false;
    } else {
      addToWatchlist(movie);
      return true;
    }
  }

  /// Get all watchlist movie IDs
  List<int> getWatchlistIds() {
    return List.from(_watchlistIds);
  }

  /// Get number of movies in watchlist
  int getWatchlistCount() {
    return _watchlistIds.length;
  }

  /// Clear all watchlist
  void clearWatchlist() {
    _watchlistIds.clear();
  }
}
