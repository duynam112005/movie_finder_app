import 'package:injectable/injectable.dart';
import 'package:movie_finder_app/models/enums/loading_status.dart';
import 'package:movie_finder_app/movie_repository/movie_repository.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import 'cast_detail_event.dart';
import 'cast_detail_state.dart';

@injectable // để đánh dấu rằng class CastDetailBloc được tạo tự động và quản lý bởi GetIt
class CastDetailBloc extends HydratedBloc<CastDetailEvent, CastDetailState> {
  final MovieRepository movieRepository;

  CastDetailBloc(this.movieRepository) : super(const CastDetailState()) {
    on<CastDetailEvent>((event, emit) async {
      await event.map(
        //dùng map để duyệt tất cả các variant của event
        fetchCastDetail: (event) async {
          emit(state.copyWith(loadingStatus: LoadingStatus.loading));
          try {
            final castDetail = await movieRepository.fetchCredit(event.movieId);
            emit(state.copyWith(loadingStatus: LoadingStatus.success, castDetail: castDetail));
          } catch (error) {
            emit(state.copyWith(loadingStatus: LoadingStatus.failure, error: 'Error: ${error.toString()}'));
          }
        },
      );
    });
  }

  @override
  CastDetailState? fromJson(Map<String, dynamic> json) {
    return CastDetailState.fromJson(json);
  }

  @override
  Map<String, dynamic>? toJson(CastDetailState state) {
    return state.toJson();
  }
}
