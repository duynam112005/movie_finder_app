// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:movie_finder_app/cast_detail/cast_detail_bloc.dart' as _i614;
import 'package:movie_finder_app/di/register_module.dart' as _i555;
import 'package:movie_finder_app/home/home_bloc.dart' as _i467;
import 'package:movie_finder_app/movie_api/movie_api.dart' as _i819;
import 'package:movie_finder_app/movie_detail/movie_detail_bloc.dart' as _i339;
import 'package:movie_finder_app/movie_repository/movie_repository.dart'
    as _i178;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio());
    gh.lazySingleton<_i819.MovieApi>(
      () => registerModule.movieApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i178.MovieRepository>(
      () => _i178.MovieRepository(gh<_i819.MovieApi>()),
    );
    gh.factory<_i467.HomeBloc>(
      () => _i467.HomeBloc(gh<_i178.MovieRepository>()),
    );
    gh.factory<_i614.CastDetailBloc>(
      () => _i614.CastDetailBloc(gh<_i178.MovieRepository>()),
    );
    gh.factory<_i339.MovieDetailBloc>(
      () => _i339.MovieDetailBloc(gh<_i178.MovieRepository>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i555.RegisterModule {}
