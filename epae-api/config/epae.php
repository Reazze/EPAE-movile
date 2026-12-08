<?php

declare(strict_types=1);

return [
    'timezone' => env('EPAE_TIMEZONE', 'America/Lima'),

    'demo' => [
        'enabled' => (bool) env('EPAE_DEMO_ENABLED', false),
        'password' => env('DEMO_PASSWORD', 'Epae2026!'),
    ],
    'qr' => [
        'ttl_seconds' => (int) env('EPAE_QR_TTL', 20),
        'grace_seconds' => (int) env('EPAE_QR_GRACE', 5),
    ],

    'attendance' => [
        'on_time_minutes' => (int) env('EPAE_ON_TIME_MINUTES', 10),
        'late_minutes' => (int) env('EPAE_LATE_MINUTES', 30),
        'max_gps_accuracy_meters' => (int) env('EPAE_MAX_GPS_ACCURACY', 50),
        'sync_max_age_hours' => (int) env('EPAE_SYNC_MAX_AGE_HOURS', 72),
        'sync_batch_max' => (int) env('EPAE_SYNC_BATCH_MAX', 100),
    ],

    // Coordenadas de ejemplo (centro de Huancayo): reemplazar por las del local real.
    'geofence' => [
        'enabled' => (bool) env('EPAE_GEOFENCE_ENABLED', true),
        'latitude' => (float) env('EPAE_GEOFENCE_LAT', -12.0653),
        'longitude' => (float) env('EPAE_GEOFENCE_LNG', -75.2049),
        'radius_meters' => (int) env('EPAE_GEOFENCE_RADIUS', 150),
    ],

    'auth' => [
        'access_token_ttl_minutes' => (int) env('EPAE_ACCESS_TTL', 15),
        'refresh_token_ttl_days' => (int) env('EPAE_REFRESH_TTL', 30),
    ],

    'uploads' => [
        'justification_max_kb' => 5120,
        'profile_photo_max_kb' => 2048,
    ],

    'reports' => [
        'min_attendance_rate' => 70,
    ],
    
];
