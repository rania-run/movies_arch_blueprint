import 'package:dio/dio.dart';
import 'package:movies_arch_blueprint/core/env/env.dart';

/// Injects the TMDB v4 Bearer token into every outgoing request.
class TmdbAuthInterceptor extends Interceptor {
  TmdbAuthInterceptor() {
    assert(
      Env.tmdbReadAccessToken.isNotEmpty,
      'TMDB_READ_ACCESS_TOKEN is empty. '
      'Make sure .env is populated and build_runner has been run.',
    );
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['Authorization'] = 'Bearer ${Env.tmdbReadAccessToken}';
    handler.next(options);
  }
}
