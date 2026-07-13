import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../blocs/home_bloc/home_bloc.dart';
import '../../../blocs/home_bloc/home_state.dart';
import '../../../core/app_box_shadows.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_gradients.dart';
import '../../../core/app_image_paths.dart';
import '../../../core/app_text_styles.dart';
import '../../../models/entities/movie_entity/movie_entity.dart';
import '../../../models/enums/loading_status.dart';
import '../../pages/movie_detail_page/movie_detail_page.dart';

class PopularMovieSection extends StatefulWidget {
  const PopularMovieSection({super.key});

  @override
  State<PopularMovieSection> createState() => _PopularMovieSectionState();
}

class _PopularMovieSectionState extends State<PopularMovieSection> {
  late PageController _moviePopularController;
  int _currentMoviePopular = 1;

  @override
  void initState() {
    _moviePopularController = PageController(initialPage: 1,viewportFraction: 0.8);
    super.initState();
  }

  @override
  void dispose() {
    _moviePopularController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: BlocBuilder<HomeBloc, HomeState>(
        buildWhen: (prev, current){
          return current.loadingPopularStatus != prev.loadingPopularStatus || current.moviesPopular != prev.moviesPopular;
        },
        builder: (context, state) {
          if (state.loadingPopularStatus == LoadingStatus.loading) {
            return Center(child: CircularProgressIndicator());
          } else if (state.loadingPopularStatus == LoadingStatus.success) {
            final List<MovieEntity> moviePopular = state.moviesPopular!;
            return PageView.builder(
              controller: _moviePopularController,
              itemCount: moviePopular.length,
              onPageChanged: (index) {
                setState(() {
                  _currentMoviePopular = index;
                });
              },
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    int movieId = moviePopular[index].id ?? 0;
                    String poster = moviePopular[index].fullPosterUrl;

                    FocusScope.of(
                      context,
                    ).requestFocus(FocusNode()); // reset Focus trước khi push
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            MovieDetailPage(movieId: movieId, poster: poster,),
                      ),
                    );
                  },
                  child: FractionallySizedBox(
                    heightFactor: _currentMoviePopular == index ? 1 : 0.8,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              image: DecorationImage(
                                image: NetworkImage(moviePopular[index].fullBackDropUrl),
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              gradient: AppGradient.darkFadeGradient,
                              boxShadow: [AppBoxShadows.boxShadow],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.fromLTRB(26, 0, 80, 16),
                            //xu ly ten phim qua dai
                            child: Align(
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                moviePopular[index].title ?? "",
                                //1: thêm dấu !: nếu moviePopular không có => lỗi trắng màn hình
                                //2: ?? ""
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.textTitleAndTitleMovie,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 20,
                            right: 26,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.goldenYellow,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    AppImagePaths.iconIMDb,
                                    height: 4,
                                    width: 14,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${moviePopular[index].voteAverage}',
                                    style: AppTextStyles.textRate,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (_currentMoviePopular != index)
                            Container(
                              decoration: BoxDecoration(
                                gradient: AppGradient.gradientSubPage,
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          } else if (state.loadingPopularStatus == LoadingStatus.failure) {
            return Center(child: Text('Error: ${state.errorPopular}'));
          }
          return const SizedBox();
        },
      ),
    );
  }
}
