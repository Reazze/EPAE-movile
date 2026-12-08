<?php

declare(strict_types=1);

namespace App\Console\Commands;

use App\Features\Sessions\Models\ClassSession;
use App\Features\Sessions\Models\Module;
use Illuminate\Console\Command;

class GenerateDemoDay extends Command
{
    protected $signature = 'epae:demo-day';

    protected $description = 'Crea las sesiones de clase de hoy para los módulos activos (demostración).';

    public function handle(): int
    {
        $today = now((string) config('epae.timezone'))->startOfDay();
        $slots = [[8, 0], [10, 0], [14, 0], [16, 0]];

        $modules = Module::query()->where('is_active', true)->orderBy('id')->get();

        foreach ($modules as $index => $module) {
            [$hour, $minute] = $slots[$index % count($slots)];
            $start = $today->copy()->setTime($hour, $minute);

            ClassSession::query()->updateOrCreate(
                ['module_id' => $module->id, 'starts_at' => $start->copy()->utc()],
                [
                    'session_date' => $today->toDateString(),
                    'ends_at' => $start->copy()->addHours(2)->utc(),
                ],
            );
        }

        $this->info("Sesiones de hoy verificadas ({$modules->count()} módulos).");

        return self::SUCCESS;
    }
}