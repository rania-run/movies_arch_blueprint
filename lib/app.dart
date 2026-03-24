import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_arch_blueprint/core/logging/i_app_logger.dart';
import 'package:movies_arch_blueprint/core/network/network_client.dart';
import 'package:movies_arch_blueprint/core/network/network_client_provider.dart';
import 'package:movies_arch_blueprint/l10n/generated/app_localizations.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movies Blueprint',
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),
      home: const _ApiStatusScreen(),
    );
  }
}

class _ApiStatusScreen extends ConsumerStatefulWidget {
  const _ApiStatusScreen();

  @override
  ConsumerState<_ApiStatusScreen> createState() => _ApiStatusScreenState();
}

class _ApiStatusScreenState extends ConsumerState<_ApiStatusScreen> {
  late final Result<dynamic> _result;

  @override
  void initState() {
    super.initState();
    _result = ref
        .read(networkClientProvider)
        .get(
          '/3/authentication',
          fromJson: (json) => json,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FutureBuilder<ResultData<dynamic>>(
          future: _result,
          builder: (context, snapshot) => switch (snapshot.connectionState) {
            ConnectionState.none ||
            ConnectionState.waiting => const CircularProgressIndicator(),
            ConnectionState.active ||
            ConnectionState.done => snapshot.data!.fold(
              (failure) {
                AppLog.error('API status check failed: ${failure.message}');
                return Text(
                  failure.message,
                  style: const TextStyle(color: Colors.red),
                );
              },
              (_) {
                AppLog.info('API status check: OK');
                return const Text(
                  'API OK ✓',
                  style: TextStyle(color: Colors.green, fontSize: 18),
                );
              },
            ),
          },
        ),
      ),
    );
  }
}
