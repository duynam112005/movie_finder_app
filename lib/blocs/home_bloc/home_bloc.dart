import 'package:injectable/injectable.dart';
import 'package:movie_finder_app/models/enums/loading_status.dart';
import 'package:movie_finder_app/movie_repository/movie_repository.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import 'home_event.dart';
import 'home_state.dart';

@injectable // để đánh dấu class HomeBloc được tạo tự động và quản lý bằng GetIt
class HomeBloc extends HydratedBloc<HomeEvent, HomeState> {
  final MovieRepository movieRepository;

  HomeBloc(this.movieRepository) : super(const HomeState()) {
    //nếu ở HomeState không default trạng thái init thì ở đây phải truyền HomeState(loading: Loading.init)
    on<HomeEvent>((event, emit) async {
      await event.map(
        fetchMoviePopular: (_) => onFetchMoviePopular(event, emit),
        fetchMovieUpcoming: (_) => onFetchMovieUpcoming(event, emit),
      );
    });
  }

  Future<void> onFetchMoviePopular(HomeEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(loadingPopularStatus: LoadingStatus.loading));
    try {
      final moviePopular = await movieRepository.fetchPopular();
      emit(state.copyWith(loadingPopularStatus: LoadingStatus.success, moviesPopular: moviePopular));
    } catch (error) {
      emit(state.copyWith(loadingPopularStatus: LoadingStatus.failure, errorPopular: 'Error: ${error.toString()}'));
    }
  }

  Future<void> onFetchMovieUpcoming(HomeEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(loadingUpcomingStatus: LoadingStatus.loading));
    try {
      final movieUpcoming = await movieRepository.fetchUpcoming();
      emit(state.copyWith(loadingUpcomingStatus: LoadingStatus.success, moviesUpcoming: movieUpcoming));
    } catch (error) {
      emit(state.copyWith(loadingUpcomingStatus: LoadingStatus.failure, errorUpcoming: 'Error: ${error.toString()}'));
    }
  }

  @override
  HomeState? fromJson(Map<String, dynamic> json) {
    return HomeState.fromJson(json); //đọc lại json, tái tạo state
  }

  @override
  Map<String, dynamic>? toJson(HomeState state) {
    if (state.loadingPopularStatus == LoadingStatus.success || state.loadingUpcomingStatus == LoadingStatus.success) {
      return state.toJson(); //chuyển state sang json để lưu vào storage
    }
    return null;
  }
}
