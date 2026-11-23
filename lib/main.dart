import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app.dart';
import 'core/storage/local_storage_initializer.dart';
import 'core/utils/secure_storage_provider.dart';
import 'core/utils/device_integrity_service.dart';
import 'core/widgets/integrity_blocked_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    if (kDebugMode) FlutterError.dumpErrorToConsole(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    if (kDebugMode) debugPrint('Unhandled: $error\n$stack');
    return true;
  };

  await SystemChrome.setPreferredOrientations(
    [DeviceOrientation.portraitUp],
  );
  await initializeDateFormatting('es');
    if (await const DeviceIntegrityService().isCompromised()) {
    runApp(const IntegrityBlockedApp());
    return;
  }

  final container = ProviderContainer();
  await initLocalStorage(container.read(secureStorageProvider));

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const EpaeApp(),
    ),
  );
}