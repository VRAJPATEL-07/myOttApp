import 'dart:async';
import 'package:flutter/material.dart';
import 'package:ott_app/data/dummy_data.dart';
import 'package:ott_app/models/movie_model.dart';
import 'package:ott_app/screens/detail_screen.dart';
import 'package:ott_app/widgets/movie_card.dart';
import 'package:ott_app/widgets/section_title.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Movie> _searchResults = [];
  bool _isSearching = false;
  String _selectedGenre = '';
  Timer? _debounce;

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _handleSearch(String query) {
    // Debounce search input for efficiency
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      setState(() {
        _isSearching = query.isNotEmpty || _selectedGenre.isNotEmpty;
        _searchResults = DummyData.searchMovies(query, genreFilter: _selectedGenre.isEmpty ? null : _selectedGenre);
      });
    });
  }

  void _clearSearch() {
    _searchController.clear();
    FocusScope.of(context).unfocus();
    setState(() {
      _isSearching = false;
      _selectedGenre = '';
      _searchResults = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1a0033),
      body: CustomScrollView(
        slivers: [
          // App Bar with Search
          SliverAppBar(
            floating: true,
            backgroundColor: const Color(0xFF1a0033),
            elevation: 0,
            title: Row(
              children: [
                const Icon(
                  Icons.search,
                  color: Colors.white70,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          onChanged: _handleSearch,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Search movies...',
                            hintStyle: const TextStyle(
                              color: Colors.white54,
                              fontSize: 14,
                            ),
                            border: InputBorder.none,
                            isDense: true,
                            suffixIcon: _searchController.text.isEmpty
                                ? null
                                : IconButton(
                                    icon: const Icon(Icons.close, color: Colors.white70, size: 18),
                                    onPressed: _clearSearch,
                                  ),
                          ),
                        ),
                      ),
                      if (_isSearching)
                        TextButton(
                          onPressed: _clearSearch,
                          child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            centerTitle: false,
            toolbarHeight: 56,
          ),
          // Genre filter chips
          SliverToBoxAdapter(
            child: _buildGenreFilters(),
          ),
          // Content
          if (_isSearching)
            _buildSearchResults()
          else
            SliverList(
              delegate: SliverChildListDelegate([
                // Featured Section
                _buildFeaturedSection(),
                const SizedBox(height: 24),

                // Trending Section
                SectionTitle(
                  title: 'Trending',
                  showSeeAll: true,
                  onSeeAllTap: () {},
                ),
                _buildMovieHorizontalList(
                  DummyData.trendingMovies,
                  isLarge: true,
                ),
                const SizedBox(height: 24),

                // Coming Soon Section
                SectionTitle(
                  title: 'Coming Soon',
                  showSeeAll: true,
                  onSeeAllTap: () {},
                ),
                _buildMovieHorizontalList(DummyData.comingSoonMovies),
                const SizedBox(height: 24),

                // Best for Kids Section
                SectionTitle(
                  title: 'Best for Kids',
                  showSeeAll: true,
                  onSeeAllTap: () {},
                ),
                _buildMovieHorizontalList(DummyData.bestForKidsMovies),
                const SizedBox(height: 40),
              ]),
            ),
        ],
      ),
    );
  }

  Widget _buildFeaturedSection() {
    final featuredMovie = DummyData.trendingMovies.first;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(movie: featuredMovie),
          ),
        );
      },
      child: Stack(
        children: [
          // Feature Image
          Image.network(
            featuredMovie.backdropUrl,
            width: double.infinity,
            height: 300,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: double.infinity,
                height: 300,
                color: Colors.grey[800],
                child: const Center(
                  child: Icon(
                    Icons.image_not_supported,
                    color: Colors.grey,
                    size: 40,
                  ),
                ),
              );
            },
          ),
          // Gradient Overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    const Color(0xFF1a0033),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          // Content
          Positioned(
            bottom: 20,
            left: 16,
            right: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  featuredMovie.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF00D4FF),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        featuredMovie.genre,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '⏱️ ${featuredMovie.duration}',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.pinkAccent.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '⭐ ${featuredMovie.rating}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Play Button
          Positioned(
            bottom: 50,
            right: 20,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(movie: featuredMovie),
                  ),
                );
              },
              child: Container(
                decoration: const BoxDecoration(
                  color: Color(0xFFE91E63),
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(16),
                child: const Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMovieHorizontalList(List<Movie> movies, {bool isLarge = false}) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: List.generate(
          movies.length,
          (index) => Padding(
            padding: EdgeInsets.only(right: index == movies.length - 1 ? 0 : 12),
            child: MovieCard(
              movie: movies[index],
              isLarge: isLarge,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(movie: movies[index]),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGenreFilters() {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: DummyData.genres.length + 1,
        itemBuilder: (context, index) {
          final isAll = index == 0;
          final genre = isAll ? 'All' : DummyData.genres[index - 1];
          final selected = isAll ? _selectedGenre.isEmpty : _selectedGenre == genre;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text(genre),
              selected: selected,
              onSelected: (v) {
                setState(() {
                  if (isAll) {
                    _selectedGenre = '';
                  } else {
                    _selectedGenre = v ? genre : '';
                  }
                  final q = _searchController.text;
                  _isSearching = q.isNotEmpty || _selectedGenre.isNotEmpty;
                  _searchResults = DummyData.searchMovies(q, genreFilter: _selectedGenre.isEmpty ? null : _selectedGenre);
                });
              },
              selectedColor: const Color(0xFFE91E63),
              backgroundColor: Colors.white12,
              labelStyle: const TextStyle(color: Colors.white),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchResults() {
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.6,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final movie = _searchResults[index];
          return MovieCard(
            movie: movie,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(movie: movie),
                ),
              );
            },
          );
        },
        childCount: _searchResults.length,
      ),
    );
  }
}
