import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movie_finder_app/models/entities/movie_entity/movie_entity.dart';
import 'package:movie_finder_app/ui/pages/cast_detail_page.dart';
import 'package:movie_finder_app/models/enums/loading_status.dart';
import 'package:movie_finder_app/core/app_colors.dart';
import 'package:movie_finder_app/core/app_gradients.dart';
import 'package:movie_finder_app/core/app_image_paths.dart';
import 'package:movie_finder_app/core/app_text_styles.dart';
import 'package:readmore/readmore.dart';

import '../../blocs/cast_detail_bloc/cast_detail_bloc.dart';
import '../../blocs/cast_detail_bloc/cast_detail_event.dart';
import '../../blocs/cast_detail_bloc/cast_detail_state.dart';
import '../../blocs/movie_detail_bloc/movie_detail_bloc.dart';
import '../../blocs/movie_detail_bloc/movie_detail_event.dart';
import '../../blocs/movie_detail_bloc/movie_detail_state.dart';
import '../../core/app_box_shadows.dart';
import '../../di/injection.dart';

class MovieDetailUpcomingPage extends StatefulWidget {
  final int movieId;
  final String poster;

  const MovieDetailUpcomingPage({super.key, required this.movieId, required this.poster});

  @override
  State<MovieDetailUpcomingPage> createState() => _DetailMoviePageState();
}

class _DetailMoviePageState extends State<MovieDetailUpcomingPage> {
  late final MovieDetailBloc _movieDetailBloc;
  late final CastDetailBloc _castDetailBloc;

  @override
  void initState() {
    super.initState();
    //khởi tạo và cung cấp bloc
    _movieDetailBloc = sl<MovieDetailBloc>();
    _movieDetailBloc.add(MovieDetailEvent.fetchMovieDetail(widget.movieId));

    _castDetailBloc = sl<CastDetailBloc>();
    _castDetailBloc.add(CastDetailEvent.fetchCastDetail(widget.movieId));
  }

  @override
  void dispose(){
    super.dispose();
    _movieDetailBloc.close();
    _castDetailBloc.close();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          //anh nen
          Image.network(widget.poster),

          //lop gradient
          Container(height: 634, decoration: BoxDecoration(gradient: AppGradient.darkFadeGradient)),

          //icon_back
          Positioned(
            top: 54,
            left: 50,
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: SvgPicture.asset(AppImagePaths.iconBack),
            ),
          ),

          DraggableScrollableSheet(
            initialChildSize: 0.4,
            maxChildSize: 0.6,
            minChildSize: 0.4,
            builder: (context, controller) {
              return Container(
                decoration: BoxDecoration(
                  gradient: AppGradient.gradientPrimary,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(50),
                    topRight: Radius.circular(50),
                  ),
                  border: Border.all(width: 1, color: Colors.white.withValues(alpha: 0.3)),
                ),
                child: BlocProvider.value(
                  value: _movieDetailBloc,
                  child: BlocBuilder<MovieDetailBloc, MovieDetailState>(
                    builder: (context, state) {
                      if (state.loadingStatus == LoadingStatus.loading) {
                        return Center(child: CircularProgressIndicator());
                      } else if (state.loadingStatus == LoadingStatus.success) {
                        final MovieEntity? movieDetail = state.moviesDetail;

                        String title = movieDetail?.title ?? '';
                        List<String> titles = title.split(':');

                        String mainText = titles[0].trim();
                        String subText = titles.length > 1 ? titles[1].trim() : '';

                        final genresName = movieDetail?.genresName ?? [];
                        final genres = genresName.take(2).join(', ');

                        return ListView(
                          controller: controller,
                          padding: EdgeInsets.zero,
                          children: [
                            const SizedBox(height: 8),

                            SvgPicture.asset(AppImagePaths.iconLine),
                            const SizedBox(height: 8),

                            //Title
                            subText != ""
                                ? Text.rich(
                                    style: TextStyle(fontWeight: FontWeight.w700),
                                    textAlign: TextAlign.center,
                                    TextSpan(
                                      children: [
                                        TextSpan(
                                          text: '$mainText\n',
                                          style: AppTextStyles.textTitleAndTitleMovie.copyWith(
                                            height: 1,
                                            fontSize: 64,
                                          ),
                                        ),
                                        TextSpan(
                                          text: subText,
                                          style: AppTextStyles.textTitleAndTitleMovie.copyWith(
                                            height: 2,
                                            color: Colors.white.withAlpha((0.5 * 255).toInt()),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : Text(
                                    mainText,
                                    style: AppTextStyles.textTitleAndTitleMovie.copyWith(
                                      height: 1,
                                      fontSize: 64,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),

                            const SizedBox(height: 28),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 48),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    _buildTag(genres),
                                    const SizedBox(width: 10),
                                    _buildTag("16+"),
                                    const SizedBox(width: 10),
                                    _buildRating(AppImagePaths.iconIMDb, movieDetail?.voteAverage),
                                    const SizedBox(width: 20),
                                    SvgPicture.asset(AppImagePaths.iconShare),
                                    const SizedBox(width: 10),
                                    SvgPicture.asset(AppImagePaths.iconFavourite),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 50),
                              child: ReadMoreText(
                                movieDetail?.overview ?? '',
                                style: AppTextStyles.textReadMoreAndSeeAll,
                                colorClickableText: AppColors.blue,
                                trimMode: TrimMode.Line,
                                trimLines: 3,
                                trimCollapsedText: 'More',
                                trimExpandedText: 'Less',
                              ),
                            ),
                            const SizedBox(height: 20),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 50),
                              child: Row(
                                children: [
                                  Text('Cast', style: AppTextStyles.textTitleAndTitleMovie),
                                  Spacer(),
                                  InkWell(
                                    onTap: () {
                                      int movieId = widget.movieId;
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => CastDetailPage(movieId: movieId),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      'See All',
                                      style: AppTextStyles.textReadMoreAndSeeAll,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 40),
                              child: SizedBox(
                                height: 300,
                                child: BlocProvider.value(
                                  value: _castDetailBloc,
                                  child: BlocBuilder<CastDetailBloc, CastDetailState>(
                                    builder: (context, state) {
                                      if (state.loadingStatus == LoadingStatus.loading) {
                                        return Center(child: CircularProgressIndicator());
                                      } else if (state.loadingStatus == LoadingStatus.success) {
                                        final castDetail = state.castDetail?.cast;
                                        return ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemCount: castDetail?.length ?? 0,
                                          itemBuilder: (context, index) {
                                            return Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 10),
                                              child: SizedBox(
                                                width: 50,
                                                child: Column(
                                                  children: [
                                                    DecoratedBox(
                                                      decoration: BoxDecoration(
                                                        boxShadow: [AppBoxShadows.boxShadow],
                                                      ),
                                                      child: ClipRRect(
                                                        borderRadius: BorderRadius.circular(15),
                                                        child: Image.network(
                                                          castDetail![index].fullProfileImage,
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(height: 8),
                                                    Text(
                                                      castDetail[index].nameActor ?? "",
                                                      style: AppTextStyles.textName,
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    const SizedBox(height: 4),
                                                    Text(
                                                      castDetail[index].character ?? "",
                                                      style: AppTextStyles.textName.copyWith(
                                                        color: AppColors.white.withValues(
                                                          alpha: 0.5,
                                                        ),
                                                      ),
                                                      textAlign: TextAlign.center,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        );
                                      } else if (state.loadingStatus == LoadingStatus.failure) {
                                        return Text('Error: ${state.error}');
                                      }
                                      return const SizedBox();
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      } else if (state.loadingStatus == LoadingStatus.failure) {
                        return Text('Error: ${state.error}');
                      }
                      return const SizedBox();
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

Widget _buildTag(String text) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      gradient: AppGradient.gradientTag,
      boxShadow: [AppBoxShadows.boxShadow],
      borderRadius: BorderRadius.circular(15),
    ),
    child: Text(text, style: AppTextStyles.textTag),
  );
}

Widget _buildRating(String imagePath, var voteAverage) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: AppColors.goldenYellow,
      borderRadius: BorderRadius.circular(15),
      boxShadow: [AppBoxShadows.boxShadow],
    ),
    child: Row(
      children: [
        SvgPicture.asset(imagePath),
        SizedBox(width: 10),
        Text('$voteAverage', style: AppTextStyles.textRate.copyWith(fontSize: 12)),
      ],
    ),
  );
}
