import 'package:ott_app/models/movie_model.dart';

class SportsEvent {
  final int id;
  final String title;
  final String sport;
  final String teams;
  final String date;
  final String time;
  final String channel;
  final bool isLive;

  SportsEvent({
    required this.id,
    required this.title,
    required this.sport,
    required this.teams,
    required this.date,
    required this.time,
    required this.channel,
    required this.isLive,
  });
}

class LiveShow {
  final int id;
  final String title;
  final String genre;
  final String description;
  final String time;
  final String channel;
  final String icon;

  LiveShow({
    required this.id,
    required this.title,
    required this.genre,
    required this.description,
    required this.time,
    required this.channel,
    required this.icon,
  });
}

class DummyData {
  static final List<String> genres = [
    'Action',
    'Adventure',
    'Animation',
    'Sci-Fi',
    'Fantasy',
    'Comedy',
    'Drama',
    'Thriller',
    'Romance',
  ];
  static final List<Movie> trendingMovies = [
    Movie(
      id: 1,
      title: 'Avengers: End Game',
      description:
          'Avengers: Endgame is a 2019 American superhero film based on the Marvel Comics superhero team the Avengers. Produced by Marvel Studios and distributed by Walt Disney Pictures.',
      imageUrl:
          'https://via.placeholder.com/150x225?text=Avengers+End+Game',
      backdropUrl:
          'https://via.placeholder.com/1400x800?text=Avengers+End+Game',
      rating: 9.6,
      genre: 'Action',
      duration: '2H 30Min',
      cast: [
        'Robert Downey Jr.',
        'Chris Evans',
        'Mark Ruffalo',
        'Chris Hemsworth',
        'Scarlett Johansson'
      ],
      relatedMovies: ['Iron Man', 'Captain America', 'Thor'],
      director: 'Anthony J. Russo',
      screenplay: 'Stephen McFeely',
      production: 'Kevin Feige',
    ),
    Movie(
      id: 2,
      title: 'Thor: Love and Thunder',
      description:
          'Thor: Love and Thunder is an upcoming American superhero film based on the Marvel Comics character Thor, produced by Marvel Studios.',
      imageUrl:
          'https://via.placeholder.com/150x225?text=Thor+Love+Thunder',
      backdropUrl:
          'https://via.placeholder.com/1400x800?text=Thor+Love+Thunder',
      rating: 8.9,
      genre: 'Action',
      duration: '2H 30Min',
      cast: [
        'Chris Hemsworth',
        'Natalie Portman',
        'Russell Crowe',
        'Christian Bale'
      ],
      relatedMovies: ['Thor', 'Avengers', 'Loki'],
      director: 'Taika Waititi',
      screenplay: 'Jennifer Kaytin Robinson',
      production: 'Kevin Feige',
    ),
    Movie(
      id: 3,
      title: 'The Dark Knight',
      description:
          'The Dark Knight is a 2008 superhero film directed by Christopher Nolan. Based on the DC Comics character Batman.',
      imageUrl: 'https://via.placeholder.com/150x225?text=The+Dark+Knight',
      backdropUrl:
          'https://via.placeholder.com/1400x800?text=The+Dark+Knight',
      rating: 9.0,
      genre: 'Action',
      duration: '2H 32Min',
      cast: ['Christian Bale', 'Heath Ledger', 'Aaron Eckhart', 'Gary Oldman'],
      relatedMovies: ['Batman Begins', 'The Dark Knight Rises', 'Inception'],
      director: 'Christopher Nolan',
      screenplay: 'Jonathan Nolan',
      production: 'Emma Thomas',
    ),
  ];

  static final List<Movie> comingSoonMovies = [
    Movie(
      id: 4,
      title: 'Dora the Explorer',
      description: 'Dora embarks on epic adventures with her animal friends.',
      imageUrl:
          'https://via.placeholder.com/150x225?text=Dora+the+Explorer',
      backdropUrl:
          'https://via.placeholder.com/1400x800?text=Dora+the+Explorer',
      rating: 6.5,
      genre: 'Adventure',
      duration: '1H 42Min',
      cast: ['Isabela Merced', 'Eugenio Derbez'],
      relatedMovies: [],
      director: 'James Bobin',
      screenplay: 'Chris Wyatt',
      production: 'Paramount Pictures',
    ),
    Movie(
      id: 5,
      title: 'Blade Runner',
      description:
          'A blade runner must pursue and terminate four replicants who stole a ship after Earth.',
      imageUrl: 'https://via.placeholder.com/150x225?text=Blade+Runner',
      backdropUrl: 'https://via.placeholder.com/1400x800?text=Blade+Runner',
      rating: 8.1,
      genre: 'Sci-Fi',
      duration: '1H 57Min',
      cast: ['Harrison Ford', 'Rutger Hauer', 'Sean Young'],
      relatedMovies: ['Blade Runner 2049'],
      director: 'Ridley Scott',
      screenplay: 'David Peoples',
      production: 'Michael Deeley',
    ),
    Movie(
      id: 6,
      title: 'The Lord of the Rings',
      description:
          'A young hobbit must undertake his perilous journey to destroy the One Ring.',
      imageUrl:
          'https://via.placeholder.com/150x225?text=Lord+of+Rings',
      backdropUrl:
          'https://via.placeholder.com/1400x800?text=Lord+of+Rings',
      rating: 9.2,
      genre: 'Fantasy',
      duration: '3H 28Min',
      cast: ['Elijah Wood', 'Ian McKellen', 'Orlando Bloom'],
      relatedMovies: [],
      director: 'Peter Jackson',
      screenplay: 'Fran Walsh',
      production: 'New Line Cinema',
    ),
  ];

  static final List<Movie> bestForKidsMovies = [
    Movie(
      id: 7,
      title: 'Frozen',
      description:
          'When the newly crowned Queen Elsa accidentally uses her power to plunge Arendelle into eternal winter.',
      imageUrl: 'https://via.placeholder.com/150x225?text=Frozen',
      backdropUrl: 'https://via.placeholder.com/1400x800?text=Frozen',
      rating: 8.4,
      genre: 'Animation',
      duration: '1H 42Min',
      cast: ['Kristen Bell', 'Idina Menzel', 'Josh Gad'],
      relatedMovies: ['Frozen 2'],
      director: 'Chris Buck',
      screenplay: 'Jennifer Lee',
      production: 'Walt Disney Animation',
    ),
    Movie(
      id: 8,
      title: 'Ice Age',
      description:
          'Three misfit prehistoric animals struggle to work together in order to reunite a human baby.',
      imageUrl: 'https://via.placeholder.com/150x225?text=Ice+Age',
      backdropUrl: 'https://via.placeholder.com/1400x800?text=Ice+Age',
      rating: 7.6,
      genre: 'Animation',
      duration: '1H 21Min',
      cast: ['Ray Romano', 'John Leguizamo', 'Denis Leary'],
      relatedMovies: ['Ice Age: Continental Drift'],
      director: 'Chris Wedge',
      screenplay: 'Michael Berg',
      production: '20th Century Fox',
    ),
    Movie(
      id: 9,
      title: 'Toy Story',
      description:
          'A cowboy doll is accidentally pushed out the window and is replaced by an astronaut.',
      imageUrl: 'https://via.placeholder.com/150x225?text=Toy+Story',
      backdropUrl: 'https://via.placeholder.com/1400x800?text=Toy+Story',
      rating: 8.3,
      genre: 'Animation',
      duration: '1H 21Min',
      cast: ['Tom Hanks', 'Tim Allen', 'Annie Potts'],
      relatedMovies: ['Toy Story 2', 'Toy Story 3', 'Toy Story 4'],
      director: 'John Lasseter',
      screenplay: 'Joss Whedon',
      production: 'Pixar',
    ),
  ];

  // Additional category: Comedy / Romance / Thriller
  static final List<Movie> moreMovies = [
    Movie(
      id: 10,
      title: 'The Grand Romance',
      description: 'A heartwarming romantic comedy about second chances.',
      imageUrl: 'https://via.placeholder.com/150x225?text=Grand+Romance',
      backdropUrl: 'https://via.placeholder.com/1400x800?text=Grand+Romance',
      rating: 7.2,
      genre: 'Romance',
      duration: '1H 50Min',
      cast: ['Actor A', 'Actor B'],
      relatedMovies: [],
      director: 'Jane Doe',
      screenplay: 'John Smith',
      production: 'Sunrise Films',
    ),
    Movie(
      id: 11,
      title: 'Laugh Out Loud',
      description: 'An ensemble comedy that explores friendships and failures.',
      imageUrl: 'https://via.placeholder.com/150x225?text=Laugh+Out+Loud',
      backdropUrl: 'https://via.placeholder.com/1400x800?text=Laugh+Out+Loud',
      rating: 6.8,
      genre: 'Comedy',
      duration: '1H 40Min',
      cast: ['Comedian A', 'Comedian B'],
      relatedMovies: [],
      director: 'Sam Lee',
      screenplay: 'Dana White',
      production: 'Funny Studios',
    ),
    Movie(
      id: 12,
      title: 'Edge of Night',
      description: 'A tense thriller where secrets unravel in a single night.',
      imageUrl: 'https://via.placeholder.com/150x225?text=Edge+of+Night',
      backdropUrl: 'https://via.placeholder.com/1400x800?text=Edge+of+Night',
      rating: 8.0,
      genre: 'Thriller',
      duration: '2H 05Min',
      cast: ['Star A', 'Star B'],
      relatedMovies: [],
      director: 'Alex Noir',
      screenplay: 'Pat Green',
      production: 'Nightfall Pictures',
    ),
  ];

  static final List<Movie> allMovies = [
    ...trendingMovies,
    ...comingSoonMovies,
    ...bestForKidsMovies,
    ...moreMovies,
  ];

  // Improved search with optional genre filter
  static List<Movie> searchMovies(String query, {String? genreFilter}) {
    final q = query.trim().toLowerCase();
    List<Movie> results = allMovies.where((movie) {
      final matchesQuery = q.isEmpty
          ? true
          : (movie.title.toLowerCase().contains(q) ||
              movie.genre.toLowerCase().contains(q) ||
              movie.description.toLowerCase().contains(q));
      final matchesGenre = genreFilter == null || genreFilter.isEmpty
          ? true
          : movie.genre.toLowerCase() == genreFilter.toLowerCase();
      return matchesQuery && matchesGenre;
    }).toList();

    return results;
  }

  // Sports Events
  static final List<SportsEvent> sportsEvents = [
    SportsEvent(
      id: 1,
      title: 'Premier League: Manchester vs Liverpool',
      sport: 'Football',
      teams: 'Manchester United vs Liverpool FC',
      date: 'Feb 10, 2026',
      time: '19:45',
      channel: 'ESPN Sports',
      isLive: false,
    ),
    SportsEvent(
      id: 2,
      title: 'NBA Finals: Lakers vs Warriors',
      sport: 'Basketball',
      teams: 'Los Angeles Lakers vs Golden State Warriors',
      date: 'Feb 15, 2026',
      time: '20:30',
      channel: 'NBA TV',
      isLive: false,
    ),
    SportsEvent(
      id: 3,
      title: 'Cricket: India vs Australia',
      sport: 'Cricket',
      teams: 'India vs Australia',
      date: 'Today',
      time: '14:00',
      channel: 'Sports Central',
      isLive: true,
    ),
    SportsEvent(
      id: 4,
      title: 'Tennis Grand Slam',
      sport: 'Tennis',
      teams: 'World Championship',
      date: 'Feb 20, 2026',
      time: '15:00',
      channel: 'Tennis Plus',
      isLive: false,
    ),
    SportsEvent(
      id: 5,
      title: 'Formula 1 Race',
      sport: 'Motor Racing',
      teams: 'Monaco Grand Prix',
      date: 'Feb 25, 2026',
      time: '14:30',
      channel: 'F1 Channel',
      isLive: false,
    ),
  ];

  // Live TV Shows
  static final List<LiveShow> liveShows = [
    LiveShow(
      id: 1,
      title: 'Breaking News Tonight',
      genre: 'News',
      description: 'Latest news from around the world',
      time: '20:00',
      channel: 'News 24',
      icon: '📰',
    ),
    LiveShow(
      id: 2,
      title: 'The Late Night Show',
      genre: 'Entertainment',
      description: 'Comedy, interviews, and performances',
      time: '23:00',
      channel: 'Entertainment Plus',
      icon: '🎭',
    ),
    LiveShow(
      id: 3,
      title: 'Cooking Master',
      genre: 'Cooking',
      description: 'Live cooking show with celebrity chefs',
      time: '18:30',
      channel: 'Food Channel',
      icon: '🍳',
    ),
    LiveShow(
      id: 4,
      title: 'Music Live Sessions',
      genre: 'Music',
      description: 'Live performances by top artists',
      time: '21:00',
      channel: 'Music TV',
      icon: '🎵',
    ),
    LiveShow(
      id: 5,
      title: 'Travel & Adventure',
      genre: 'Documentary',
      description: 'Explore exotic destinations worldwide',
      time: '19:00',
      channel: 'Discovery',
      icon: '✈️',
    ),
    LiveShow(
      id: 6,
      title: 'Gaming Tournament',
      genre: 'Gaming',
      description: 'International esports championship',
      time: '22:00',
      channel: 'Gaming Hub',
      icon: '🎮',
    ),
  ];
}
