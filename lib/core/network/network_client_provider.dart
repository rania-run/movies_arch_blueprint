import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_arch_blueprint/core/network/network_client.dart';

final networkClientProvider = Provider<NetworkClient>(
  (_) => NetworkClient(),
);
