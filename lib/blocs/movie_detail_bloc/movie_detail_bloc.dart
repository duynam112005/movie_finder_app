import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:movie_finder_app/models/enums/loading_status.dart';
import 'package:movie_finder_app/movie_repository/movie_repository.dart';

import 'movie_detail_event.dart';
import 'movie_detail_state.dart';

@injectable // để đánh dấu rằng class MovieDetailBloc được tạo tự động và được quản lý bởi GetIt
class MovieDetailBloc extends HydratedBloc<MovieDetailEvent, MovieDetailState> {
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
            emit(state.copyWith(loadingStatus: LoadingStatus.failure, error: 'Error: ${error.toString()}'));
          }
        },
      );
    });
  }

  @override
  MovieDetailState? fromJson(Map<String, dynamic> json){
    return MovieDetailState.fromJson(json);
  }

  @override
  Map<String, dynamic>? toJson(MovieDetailState state){
    return state.toJson();
  }
}
