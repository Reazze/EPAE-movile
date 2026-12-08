<?php

use Illuminate\Support\Facades\Schedule;

Schedule::command('epae:refresh-summary')->everyFiveMinutes()->withoutOverlapping();
Schedule::command('epae:partitions')->monthlyOn(1, '02:00');

Schedule::command('model:prune')->daily();
Schedule::command('sanctum:prune-expired --hours=24')->daily();

Schedule::command('epae:demo-day')
    ->dailyAt('00:05')
    ->timezone((string) config('epae.timezone'))
    ->when(static fn () => (bool) config('epae.demo.enabled'));