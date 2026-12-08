<?php

declare(strict_types=1);

namespace App\Console\Commands;

use App\Features\Attendance\Support\PartitionManager;
use Illuminate\Console\Command;

class EnsureAttendancePartitions extends Command
{
    protected $signature = 'epae:partitions {--months=3 : Meses a futuro}';

    protected $description = 'Crea las particiones mensuales de asistencias que falten.';

    public function handle(): int
    {
        PartitionManager::ensureRange(now()->subMonth(), now()->addMonths((int) $this->option('months')));
        $this->info('Particiones verificadas.');

        return self::SUCCESS;
    }
}