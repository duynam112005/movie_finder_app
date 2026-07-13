import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../blocs/home_bloc/home_bloc.dart';
import '../../../blocs/home_bloc/home_state.dart';
import '../../../core/app_box_shadows.dart';
import '../../../core/app_gradients.dart';
import '../../../models/entities/movie_entity/movie_entity.dart';
import '../../../models/enums/loading_status.dart';
import '../../pages/movie_detail_page/movie_detail_page.dart';

class UpcomingMovieSection extends StatefulWidget {
  const UpcomingMovieSection({super.key});

  @override
  State<UpcomingMovieSection> createState() => _UpcomingMovieSectionState();
}

class _UpcomingMovieSectionState extends State<UpcomingMovieSection> {
  late PageController _upcomingMovieController;
  int _currentMovieUpcoming = 1;

  @override
  void initState() {
    _upcomingMovieController = PageController(initialPage: 1, viewportFraction: 0.38);
    super.initState();
  }

  @override
  void dispose() {
    _upcomingMovieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 214,
      child: BlocBuilder<HomeBloc, HomeState>(
        buildWhen: (prev, current){
          return current.loadingUpcomingStatus!=prev.loadingUpcomingStatus || current.moviesUpcoming!=prev.moviesUpcoming;
        },
        builder: (context, state) {
          if (state.loadingUpcomingStatus == LoadingStatus.loading) {
            return Center(child: CircularProgressIndicator());
          } else if (state.loadingUpcomingStatus == LoadingStatus.success) {
            final List<MovieEntity> movieUpcoming = state.moviesUpcoming!;
            return PageView.builder(
              controller: _upcomingMovieController,
              itemCount: movieUpcoming.length,
              onPageChanged: (index) {
                setState(() {
                  _currentMovieUpcoming = index;
                });
              },
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    int movieId = movieUpcoming[index].id ?? 0;
                    String poster = movieUpcoming[index].fullPosterUrl;
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            MovieDetailPage(movieId: movieId, poster: poster,),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(movieUpcoming[index].fullPosterUrl),
                              fit: BoxFit.fill,
                            ),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              _currentMovieUpcoming == index
                                  ? AppBoxShadows.boxShadow
                                  : const BoxShadow(),
                            ],
                          ),
                        ),
                        if (_currentMovieUpcoming != index)
                          Container(
                            decoration: BoxDecoration(
                              gradient: AppGradient.gradientSubPage,
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          else if(state.loadingUpcomingStatus == LoadingStatus.failure){
            return Center(child: Text('Error: ${state.errorUpcoming}'),);
          }
          return SizedBox();
        },
      ),
    );
  }
}
