import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movie_finder_app/cast_detail/cast_detail_bloc.dart';
import 'package:movie_finder_app/cast_detail/cast_detail_event.dart';
import 'package:movie_finder_app/core/app_gradients.dart';
import 'package:movie_finder_app/core/app_image_paths.dart';
import 'package:movie_finder_app/core/app_text_styles.dart';
import 'package:movie_finder_app/models/enums/loading_status.dart';
import 'package:movie_finder_app/models/models_api/models_api.dart';
import '../core/app_box_shadows.dart';
import '../di/injection.dart';
import 'cast_detail_state.dart';

class CastDetailPage extends StatefulWidget {
  final int movieId;

  const CastDetailPage({super.key, required this.movieId});

  @override
  State<CastDetailPage> createState() => _CastDetailPageState();
}

class _CastDetailPageState extends State<CastDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(gradient: AppGradient.gradientPrimary),
        child: Column(
          children: [
            const SizedBox(height: 60),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: SvgPicture.asset(AppImagePaths.iconBack),
                  ),
                  const SizedBox(width: 12),
                  Text('List Of Cast', style: AppTextStyles.textTitleAndTitleMovie),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: BlocProvider(
                create: (_) =>
                    sl<CastDetailBloc>()..add(CastDetailEvent.fetchCastDetail(widget.movieId)),
                child: BlocBuilder<CastDetailBloc, CastDetailState>(
                  builder: (context, state) {
                    if (state.loadingStatus == LoadingStatus.loading) {
                      return Center(child: CircularProgressIndicator());
                    } else if (state.loadingStatus == LoadingStatus.success) {
                      final castDetail = state.castDetail?.cast;
                      return ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: castDetail?.length,
                        itemBuilder: (context, index) {
                          return Container(
                            height: 60,
                            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                            child: Row(
                              children: [
                                DecoratedBox(
                                  decoration: BoxDecoration(boxShadow: [AppBoxShadows.boxShadow]),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(15),
                                    child: Image.network(
                                      castDetail![index].fullProfileImage,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(
                                            text: 'Name: ',
                                            style: AppTextStyles.textName.copyWith(fontSize: 16),
                                          ),
                                          TextSpan(
                                            text: '${castDetail[index].nameActor}\n',
                                            style: AppTextStyles.textName.copyWith(fontSize: 14),
                                          ),
                                          TextSpan(
                                            text: 'Character: ',
                                            style: AppTextStyles.textName.copyWith(fontSize: 16),
                                          ),
                                          TextSpan(
                                            text: '${castDetail[index].character}\n',
                                            style: AppTextStyles.textName.copyWith(fontSize: 14),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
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
          ],
        ),
      ),
    );
  }
}
