import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(path: '.env', obfuscate: true)
abstract class Env {
  @EnviedField(varName: 'TMDB_READ_ACCESS_TOKEN', obfuscate: true)
  static final String tmdbReadAccessToken = _Env.tmdbReadAccessToken;
}
