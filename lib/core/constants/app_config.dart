abstract final class AppConfig {
  static const String appName = 'EPAE Asistencia';
    // Splash
  static const Duration minSplashDuration = Duration(milliseconds: 1800);

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.cetproepae.edu.pe',
  );

  // Red
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 15);
  static const Duration sendTimeout = Duration(seconds: 15);

  // Geocerca (pre-validación local; la validación definitiva es del backend)
  static const double maxGpsAccuracyMeters = 50;
  static const Duration gpsTimeout = Duration(seconds: 10);

  // QR dinámico
  static const Duration qrScanCooldown = Duration(seconds: 3);

  // Offline / sync
  static const int syncBatchSize = 50;
  static const int syncMaxRetries = 5;
  static const Duration syncRetryInterval = Duration(seconds: 60);

  // Hive
  static const String offlineQueueBox = 'offline_attendance_queue';
  static const String hiveKeyStorageName = 'hive_encryption_key';
}