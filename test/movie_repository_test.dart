import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/movie_repository.dart';

void main() {
    TestWidgetsFlutterBinding.ensureInitialized();

  group('movie repository tests', () {
    test('getMovies returns mock items', () {
      final MovieRepository repository = MovieRepository();
      final List<Movie> movie = repository.getMovies();

      expect(movie.length, 2);
    });

    test('getMovies returns matching movie when id exists', () {
      final MovieRepository repository = MovieRepository();
      final Movie? movie = repository.getMovieById('the dark knight');

      expect(movie, isNotNull);
      expect(movie!.id, 'the dark knight');
      expect(movie.title, 'The Dark Knight');
    });

    test('getMovies returns null when id does not exist', () {
      final MovieRepository repository = MovieRepository();
      final Movie? movie = repository.getMovieById('non-existent');

      expect(movie, isNull);
    });

    test('loadMoviesFromAsset reads the bundled JSON menu', () async {
      final MovieRepository repository = MovieRepository();
      final List<Movie> movies = 
          await repository.loadMoviesFromAsset();
      
      expect(movies.length, 2);
      expect(movies[0].id, 'the dark knight');
      expect(movies[1].id, "ocean's eleven");
      expect(repository.getMovies(), movies);
    });
  });
}
