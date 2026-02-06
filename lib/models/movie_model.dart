class Movie {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final String backdropUrl;
  final double rating;
  final String genre;
  final String duration;
  final List<String> cast;
  final List<String> relatedMovies;
  final String director;
  final String screenplay;
  final String production;
  final bool isInWatchlist;

  Movie({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.backdropUrl,
    required this.rating,
    required this.genre,
    required this.duration,
    required this.cast,
    required this.relatedMovies,
    required this.director,
    required this.screenplay,
    required this.production,
    this.isInWatchlist = false,
  });

  Movie copyWith({
    int? id,
    String? title,
    String? description,
    String? imageUrl,
    String? backdropUrl,
    double? rating,
    String? genre,
    String? duration,
    List<String>? cast,
    List<String>? relatedMovies,
    String? director,
    String? screenplay,
    String? production,
    bool? isInWatchlist,
  }) {
    return Movie(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      backdropUrl: backdropUrl ?? this.backdropUrl,
      rating: rating ?? this.rating,
      genre: genre ?? this.genre,
      duration: duration ?? this.duration,
      cast: cast ?? this.cast,
      relatedMovies: relatedMovies ?? this.relatedMovies,
      director: director ?? this.director,
      screenplay: screenplay ?? this.screenplay,
      production: production ?? this.production,
      isInWatchlist: isInWatchlist ?? this.isInWatchlist,
    );
  }
}
