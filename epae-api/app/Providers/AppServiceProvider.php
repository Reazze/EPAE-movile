<?php

namespace App\Providers;

use Illuminate\Cache\RateLimiting\Limit;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        //
    }

    public function boot(): void
    {
        Model::shouldBeStrict(! $this->app->isProduction());
        DB::prohibitDestructiveCommands($this->app->isProduction());

        RateLimiter::for('api', static fn (Request $request) => Limit::perMinute(120)
            ->by($request->user()?->getAuthIdentifier() ?: $request->ip()));

        RateLimiter::for('login', static fn (Request $request) => [
            Limit::perMinute(20)->by((string) $request->ip()),
            Limit::perMinute(5)->by(hash('sha256', (string) $request->input('dni')).'|'.$request->ip()),
        ]);

        RateLimiter::for('refresh', static fn (Request $request) => Limit::perMinute(30)
            ->by((string) $request->ip()));
    }
}