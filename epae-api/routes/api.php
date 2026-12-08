<?php

use App\Features\Auth\Http\Controllers\AuthController;
use App\Features\Profile\Http\Controllers\ProfileController;
use Illuminate\Support\Facades\Route;

Route::prefix('v1')->group(function (): void {
    Route::prefix('auth')->group(function (): void {
        Route::post('login', [AuthController::class, 'login'])->middleware('throttle:login');
        Route::post('refresh', [AuthController::class, 'refresh'])->middleware('throttle:refresh');

        Route::middleware(['auth:sanctum', 'mobile.device'])->group(function (): void {
            Route::get('me', [AuthController::class, 'me']);
            Route::post('logout', [AuthController::class, 'logout']);
        });
    });

    Route::middleware(['auth:sanctum', 'mobile.device'])->group(function (): void {
        Route::get('profile', [ProfileController::class, 'show']);
        Route::get('profile/photo', [ProfileController::class, 'photo']);
        Route::post('profile/photo', [ProfileController::class, 'uploadPhoto']);
        Route::delete('profile/photo', [ProfileController::class, 'deletePhoto']);

        // Sesiones, asistencia, justificaciones y reportes: pasos B4 y B5.
    });
});