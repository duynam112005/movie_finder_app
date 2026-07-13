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
import 'package:movie_finder_app/ui/widgets/bottom_navigation_bar_section/bottom_navigation_bar_section.dart';
import 'package:movie_finder_app/ui/widgets/popular_movie_section/popular_movie_section.dart';
import 'package:movie_finder_app/ui/widgets/upcoming_movie_section/upcoming_movie_section.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../blocs/home_bloc/home_bloc.dart';
import '../../../di/injection.dart';
import '../../widgets/option_card/option_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  PageController moviePopularController = PageController();
  PageController movieUpcomingController = PageController();

  @override
  void dispose() {
    super.dispose();
    movieUpcomingController.dispose();
    moviePopularController.dispose();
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
          child: BlocProvider<HomeBloc>(
            create: (_) => sl<HomeBloc>()..add(HomeEvent.fetchMoviePopular())..add(HomeEvent.fetchMovieUpcoming()),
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
                PopularMovieSection(),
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
                UpcomingMovieSection(),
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
        ),
        bottomNavigationBar: BottomNavigationBarSection()
      ),
    );
  }
}
