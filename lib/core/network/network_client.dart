import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:movies_arch_blueprint/core/logging/i_app_logger.dart';
import 'package:movies_arch_blueprint/core/network/dio_exception_mapper.dart';
import 'package:movies_arch_blueprint/core/network/interceptors/tmdb_auth_interceptor.dart';
import 'package:movies_arch_blueprint/core/network/network_config.dart';
import 'package:movies_arch_blueprint/core/result/failure.dart';

/// The resolved value of a [Result] — either a [Failure] or a [T].
typedef ResultData<T> = Either<Failure, T>;

/// Async [ResultData] — resolves to either a [Failure] (Left) or a [T] (Right).
typedef Result<T> = Future<ResultData<T>>;

/// HTTP client for the TMDB API.
///
/// All methods return [Result<T>] — a [Future<Either<Failure, T>>].
/// Use [fold], [map], or a switch expression on the result to handle both paths
/// without null checks or thrown exceptions leaking to the caller.
///
/// Example:
/// ```dart
/// final result = await client.get(
///   '/3/movie/popular',
///   fromJson: PopularMoviesResponse.fromJson,
/// );
/// result.fold(
///   (failure) => log(failure.message),
///   (data)    => setState(() => _movies = data.results),
/// );
/// ```
class NetworkClient {
  NetworkClient({Dio? dio}) : _dio = dio ?? _buildDio();

  final Dio _dio;

  static Dio _buildDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: NetworkConfig.baseUrl,
        connectTimeout: NetworkConfig.connectTimeout,
        receiveTimeout: NetworkConfig.receiveTimeout,
        headers: const {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    dio.interceptors.addAll([
      TmdbAuthInterceptor(),
    ]);
    return dio;
  }

  Result<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic json) fromJson,
  }) => _execute(
    () => _dio.get<dynamic>(
      path,
      queryParameters: queryParameters,
    ),
    fromJson,
  );

  Result<T> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic json) fromJson,
  }) => _execute(
    () => _dio.post<dynamic>(
      path,
      data: data,
      queryParameters: queryParameters,
    ),
    fromJson,
  );

  Result<T> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic json) fromJson,
  }) => _execute(
    () => _dio.patch<dynamic>(
      path,
      data: data,
      queryParameters: queryParameters,
    ),
    fromJson,
  );

  Result<T> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic json) fromJson,
  }) => _execute(
    () => _dio.delete<dynamic>(
      path,
      data: data,
      queryParameters: queryParameters,
    ),
    fromJson,
  );

  Future<Either<Failure, T>> _execute<T>(
    Future<Response<dynamic>> Function() request,
    T Function(dynamic json) fromJson,
  ) async {
    try {
      final response = await request();
      return Right(fromJson(response.data));
    } on DioException catch (e, stack) {
      AppLog.error('Network request failed', error: e, stackTrace: stack);
      return Left(e.toFailure());
    } catch (e, stack) {
      AppLog.error(
        'Unexpected error in network client',
        error: e,
        stackTrace: stack,
      );
      return Left(Failure.unknown(message: 'Unexpected error: $e', error: e));
    }
  }
}
