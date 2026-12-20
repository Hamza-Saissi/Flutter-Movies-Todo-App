import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class MoviesPage extends StatefulWidget {
  const MoviesPage({super.key});

  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {
  static const _apiKey = 'a610ea89e6d8d55190271ab7d5522f70';
  late Future<List<Movie>> _movies;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _movies = _fetchMovies();
  }

  Future<List<Movie>> _fetchMovies() async {
    final res = await http.get(Uri.parse('https://api.themoviedb.org/3/movie/top_rated?api_key=$_apiKey&language=fr-FR&page=1'));
    if (res.statusCode != 200) throw Exception('Erreur ${res.statusCode}');
    final List results = jsonDecode(res.body)['results'];
    return results.map((e) => Movie.fromJson(e)).toList();
  }

  void _showMovieDetails(Movie movie) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(movie.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(
              movie.overview.isEmpty ? 'Pas de synopsis disponible.' : movie.overview,
              style: const TextStyle(height: 1.4, color: Colors.black87),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: FilledButton.icon(
                onPressed: () => Navigator.pop(ctx),
                icon: const Icon(Icons.close),
                label: const Text('Fermer'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Top Rated Movies', style: TextStyle(fontWeight: FontWeight.bold))),
      body: FutureBuilder<List<Movie>>(
        future: _movies,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (snap.hasError) {
            return Center(
              child: FilledButton.icon(
                onPressed: () => setState(() => _movies = _fetchMovies()),
                icon: const Icon(Icons.refresh),
                label: const Text('Réessayer'),
              ),
            );
          }

          final movies = (snap.data ?? []).where((m) => m.title.toLowerCase().contains(_query.toLowerCase())).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: const InputDecoration(hintText: 'Rechercher un film...', prefixIcon: Icon(Icons.search)),
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 220,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                  ),
                  itemCount: movies.length,
                  itemBuilder: (context, i) {
                    final movie = movies[i];
                    return Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => _showMovieDetails(movie),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: movie.posterPath.isEmpty
                                  ? const Center(child: Icon(Icons.movie, size: 48))
                                  : Image.network('https://image.tmdb.org/t/p/w500${movie.posterPath}', width: double.infinity, fit: BoxFit.cover),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: Text(movie.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}