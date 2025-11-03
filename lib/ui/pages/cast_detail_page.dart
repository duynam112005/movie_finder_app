import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movie_finder_app/core/app_gradients.dart';
import 'package:movie_finder_app/core/app_image_paths.dart';
import 'package:movie_finder_app/core/app_text_styles.dart';
import 'package:movie_finder_app/models/enums/loading_status.dart';
import 'package:movie_finder_app/models/entities/movie_entity/movie_entity.dart';
import '../../blocs/cast_detail_bloc/cast_detail_bloc.dart';
import '../../blocs/cast_detail_bloc/cast_detail_event.dart';
import '../../blocs/cast_detail_bloc/cast_detail_state.dart';
import '../../core/app_box_shadows.dart';
import '../../di/injection.dart';

class CastDetailPage extends StatefulWidget {
  final int movieId;

  const CastDetailPage({super.key, required this.movieId});

  @override
  State<CastDetailPage> createState() => _CastDetailPageState();
}

class _CastDetailPageState extends State<CastDetailPage> {
  late final CastDetailBloc _castDetailBloc;

  @override
  void initState() {
    super.initState();
    //khởi tạo và cung cấp bloc (BlocProvider)
    _castDetailBloc = sl<CastDetailBloc>();
    _castDetailBloc.add(CastDetailEvent.fetchCastDetail(widget.movieId));
  }

  @override
  void dispose(){
    super.dispose();
    _castDetailBloc.close();
  }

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
              child: BlocProvider.value(
                value: _castDetailBloc,
                child: BlocBuilder<CastDetailBloc, CastDetailState>(
                  builder: (context, state) {
                    if (state.loadingStatus == LoadingStatus.loading) {
                      return Center(child: CircularProgressIndicator());
                    } else if (state.loadingStatus == LoadingStatus.success) {
                      final List<MovieEntity>? castDetail = state.castDetail?.cast;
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
