<?php

declare(strict_types=1);

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;

class RefreshAttendanceSummary extends Command
{
    protected $signature = 'epae:refresh-summary';

    protected $description = 'Refresca la vista materializada mv_monthly_attendance_summary.';

    public function handle(): int
    {
        DB::unprepared('REFRESH MATERIALIZED VIEW CONCURRENTLY mv_monthly_attendance_summary');
        $this->info('Resumen mensual actualizado.');

        return self::SUCCESS;
    }
}