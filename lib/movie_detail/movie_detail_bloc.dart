import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:movie_finder_app/models/enums/loading_status.dart';
import 'package:movie_finder_app/movie_detail/movie_detail_event.dart';
import 'package:movie_finder_app/movie_detail/movie_detail_state.dart';
import 'package:movie_finder_app/movie_repository/movie_repository.dart';

@injectable
class MovieDetailBloc extends Bloc<MovieDetailEvent, MovieDetailState> {
  final MovieRepository movieRepository;

  MovieDetailBloc(this.movieRepository)
    : super(const MovieDetailState()) {
    on<MovieDetailEvent>((event, emit) async {
      await event.map(
        fetchMovieDetail: (event) async {
          emit(state.copyWith(loadingStatus: LoadingStatus.loading));
          try {
            final movieDetail = await movieRepository.fetchDetail(event.movieId);
            emit(state.copyWith(moviesDetail: movieDetail, loadingStatus: LoadingStatus.success));
          } catch (error) {
            emit(state.copyWith(loadingStatus: LoadingStatus.failure, error: 'Error: $error'));
          }
        },
      );
    });
  }
}
