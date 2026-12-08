abstract final class AppConfig {
  static const String appName = 'EPAE Asistencia';
  // Splash
  static const Duration minSplashDuration = Duration(milliseconds: 1800);

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.cetproepae.edu.pe',
  );
  static const bool useMockAuth = bool.fromEnvironment(
    'USE_MOCK_AUTH',
    defaultValue: false,
  );

  // Red
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 15);
  static const Duration sendTimeout = Duration(seconds: 15);

  // Geocerca (pre-validación local; la validación definitiva es del backend)
  static const double maxGpsAccuracyMeters = 50;
    // Ajustes locales
  static const String settingsBox = 'app_settings';

  // Alertas preventivas (% de asistencia)
  static const double minAttendanceRate = 70;
  static const double warningAttendanceRate = 80;
  static const int minSessionsForAlert = 3;
    // Seguridad de release
  static const String pinnedSpkiSha256 =
      String.fromEnvironment('PINNED_SPKI_SHA256');
  static const bool allowUnpinned = bool.fromEnvironment('ALLOW_UNPINNED');
  static const bool skipIntegrityCheck =
      bool.fromEnvironment('SKIP_INTEGRITY_CHECK');
      
  static const Duration gpsTimeout = Duration(seconds: 10);

  // QR dinámico
  static const Duration qrScanCooldown = Duration(seconds: 3);

  // Offline / sync
  static const int syncBatchSize = 50;
  static const int syncMaxRetries = 5;
  static const Duration syncRetryInterval = Duration(seconds: 60);
  
    // Adjuntos
  static const Duration uploadTimeout = Duration(seconds: 60);
  static const int maxAttachmentBytes = 5 * 1024 * 1024;
  static const int maxProfilePhotoBytes = 2 * 1024 * 1024;

  // Hive
  static const String offlineQueueBox = 'offline_attendance_queue';
  static const String hiveKeyStorageName = 'hive_encryption_key';
}
