import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:movie_finder_app/blocs/home_bloc/home_event.dart';
import 'package:movie_finder_app/core/app_box_shadows.dart';
import 'package:movie_finder_app/core/app_gradients.dart';
import 'package:movie_finder_app/core/app_image_paths.dart';
import 'package:movie_finder_app/core/app_text_styles.dart';
import 'package:movie_finder_app/models/enums/loading_status.dart';
import 'package:movie_finder_app/models/entities/movie_entity/movie_entity.dart';
import 'package:movie_finder_app/ui/pages/movie_detail_upcoming_page.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:movie_finder_app/ui/widgets/bottom_navigation_bar.dart';
import 'package:movie_finder_app/ui/pages/movie_detail_popular_page.dart';

import '../../blocs/home_bloc/home_bloc.dart';
import '../../blocs/home_bloc/home_state.dart';
import '../../core/app_colors.dart';
import '../../di/injection.dart';
import '../../ui/widgets/option_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentPage = 0;
  int currentMoviePopular = 1;
  int currentMovieUpcoming = 1;

  PageController moviePopularController = PageController();
  PageController movieUpcomingController = PageController();

  late final HomeBloc _moviePopularBloc;
  late final HomeBloc _movieUpcomingBloc;

  @override
  void initState() {
    super.initState();

    //controller cua 2 movie popular va upcoming
    moviePopularController = PageController(initialPage: 1, viewportFraction: 0.8);
    movieUpcomingController = PageController(initialPage: 1, viewportFraction: 0.38);

    //khởi tạo và cung cấp bloc (BlocProvider)
    _moviePopularBloc = sl<HomeBloc>();
    _moviePopularBloc.add(HomeEvent.fetchMoviePopular());

    _movieUpcomingBloc = sl<HomeBloc>();
    _movieUpcomingBloc.add(HomeEvent.fetchMovieUpcoming());
  }

  @override
  void dispose() {
    super.dispose();
    movieUpcomingController.dispose(); //loại đối tượng là controller nên dùng dispose
    moviePopularController.dispose();

    _moviePopularBloc.close(); //loại đối tượng là bloc nên dùng close
    _movieUpcomingBloc.close();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: DecoratedBox(
          decoration: BoxDecoration(gradient: AppGradient.gradientPrimary),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const SizedBox(height: 78),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Row(
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Hello, ',
                            style: AppTextStyles.textTitleAndTitleMovie.copyWith(
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(text: 'Jane!', style: AppTextStyles.textTitleAndTitleMovie),
                        ],
                      ),
                    ),
                    const Spacer(),
                    SvgPicture.asset(AppImagePaths.iconNotification),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: AppGradient.gradientTextFieldAndBottomNavi,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(width: 1, color: Colors.white.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        child: SvgPicture.asset(AppImagePaths.iconSearch),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search',
                            hintStyle: AppTextStyles.textField.copyWith(
                              color: Colors.white.withValues(alpha: 0.5),
                            ),
                            isCollapsed: true,
                            border: InputBorder.none,
                          ),
                          style: AppTextStyles.textField,
                          showCursor: false,
                          keyboardType: TextInputType.text,
                        ),
                      ),
                      Container(
                        height: 35,
                        decoration: BoxDecoration(
                          border: Border.all(width: 1, color: Colors.white.withValues(alpha: 0.2)),
                        ),
                      ),
                      const SizedBox(width: 16),
                      SvgPicture.asset(AppImagePaths.iconVoice),
                      const SizedBox(width: 16),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 26),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Text('Most Popular', style: AppTextStyles.textTitleAndTitleMovie),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 140,
                child: BlocProvider.value(
                  value: _moviePopularBloc,
                  child: BlocBuilder<HomeBloc, HomeState>(
                    builder: (context, state) {
                      if (state.loadingStatus == LoadingStatus.loading) {
                        return Center(child: CircularProgressIndicator());
                      } else if (state.loadingStatus == LoadingStatus.success) {
                        final List<MovieEntity>? moviePopular = state.movie?.results;
                        return PageView.builder(
                          controller: moviePopularController,
                          itemCount: moviePopular?.length,
                          onPageChanged: (index) {
                            setState(() {
                              currentMoviePopular = index;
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
                                        MovieDetailPopularPage(movieId: movieId, poster: poster),
                                  ),
                                );
                              },
                              child: FractionallySizedBox(
                                heightFactor: currentMoviePopular == index ? 1 : 0.8,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  child: Stack(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(30),
                                          image: DecorationImage(
                                            image: NetworkImage(
                                              moviePopular![index].fullBackDropUrl,
                                            ),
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
                                      if (currentMoviePopular != index)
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
                      } else if (state.loadingStatus == LoadingStatus.failure) {
                        return Center(child: Text('Error: ${state.error}'));
                      }
                      return const SizedBox();
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: SmoothPageIndicator(
                  controller: moviePopularController,
                  count: 3,
                  effect: SlideEffect(dotHeight: 8, dotWidth: 8, spacing: 6),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Row(
                  children: [
                    Expanded(
                      child: OptionCard(iconCardName: AppImagePaths.iconGenres, cardName: 'Genres'),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: OptionCard(iconCardName: AppImagePaths.iconTV, cardName: 'TV serries'),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: OptionCard(
                        iconCardName: AppImagePaths.iconMovie,
                        cardName: 'moviePopular',
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: OptionCard(
                        iconCardName: AppImagePaths.iconTheatre,
                        cardName: 'In Theatre',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 36),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Text('Upcoming Releases', style: AppTextStyles.textTitleAndTitleMovie),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 214,
                child: BlocProvider.value(
                  value: _movieUpcomingBloc,
                  child: BlocBuilder<HomeBloc, HomeState>(
                    builder: (context, state) {
                      if (state.loadingStatus == LoadingStatus.loading) {
                        return Center(child: CircularProgressIndicator());
                      } else if (state.loadingStatus == LoadingStatus.success) {
                        final List<MovieEntity> movieUpcoming = state.movie!.results;
                        return PageView.builder(
                          controller: movieUpcomingController,
                          itemCount: movieUpcoming.length,
                          onPageChanged: (index) {
                            setState(() {
                              currentMovieUpcoming = index;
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
                                        MovieDetailUpcomingPage(movieId: movieId, poster: poster),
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
                                          currentMovieUpcoming == index
                                              ? AppBoxShadows.boxShadow
                                              : const BoxShadow(),
                                        ],
                                      ),
                                    ),
                                    if (currentMovieUpcoming != index)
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
                      return SizedBox();
                    },
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Center(
                child: SmoothPageIndicator(
                  controller: movieUpcomingController,
                  count: 3,
                  effect: SlideEffect(dotHeight: 8, dotWidth: 8, spacing: 6),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(gradient: AppGradient.gradientPrimary),
          child: Container(
            decoration: BoxDecoration(
              gradient: AppGradient.gradientTextFieldAndBottomNavi,
              border: Border(top: BorderSide(width: 1, color: Colors.white.withValues(alpha: 0.2))),
            ),
            child: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.transparent,
              elevation: 0,
              onTap: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              items: [
                BottomNavigationBarItem(
                  icon: BottomNavItem(
                    iconPath: AppImagePaths.iconHome,
                    index: 0,
                    currentPage: currentPage,
                  ),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: BottomNavItem(
                    iconPath: AppImagePaths.iconFavourite,
                    index: 1,
                    currentPage: currentPage,
                  ),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: BottomNavItem(
                    iconPath: AppImagePaths.iconTicket,
                    index: 2,
                    currentPage: currentPage,
                  ),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: BottomNavItem(
                    iconPath: AppImagePaths.iconAccount,
                    index: 3,
                    currentPage: currentPage,
                  ),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: BottomNavItem(
                    iconPath: AppImagePaths.iconShuffle,
                    index: 4,
                    currentPage: currentPage,
                  ),
                  label: '',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
