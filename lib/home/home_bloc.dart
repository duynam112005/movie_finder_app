import 'package:injectable/injectable.dart';
import 'package:movie_finder_app/home/home_event.dart';
import 'package:movie_finder_app/home/home_state.dart';
import 'package:movie_finder_app/models/enums/loading_status.dart';
import 'package:movie_finder_app/movie_repository/movie_repository.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

@injectable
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

    if(state.movie==null){//nếu movie lần đầu ch có dữ liệu thì mới add, các lần sau tự động hiện dữ liệu, kh cần fetch
      add(HomeEvent.fetchMoviePopular());
      add(HomeEvent.fetchMovieUpcoming());
    }
  }

  Future<void> onFetchMoviePopular(HomeEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(loadingStatus: LoadingStatus.loading));
    try {
      final moviePopular = await movieRepository.fetchPopular();
      emit(state.copyWith(loadingStatus: LoadingStatus.success, movie: moviePopular));
    } catch (error) {
      emit(state.copyWith(loadingStatus: LoadingStatus.failure, error: 'Error: $error'));
    }
  }

  Future<void> onFetchMovieUpcoming(HomeEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(loadingStatus: LoadingStatus.loading));
    try {
      final movieUpcoming = await movieRepository.fetchUpcoming();
      emit(state.copyWith(loadingStatus: LoadingStatus.success, movie: movieUpcoming));
    } catch (error) {
      emit(state.copyWith(loadingStatus: LoadingStatus.failure, error: 'Error: $error'));
    }
  }

  @override
  HomeState? fromJson(Map<String,dynamic> json) {
    return HomeState.fromJson(json);
  }

  @override
  Map<String,dynamic>? toJson(HomeState state){
    return state.toJson();
  }
}
