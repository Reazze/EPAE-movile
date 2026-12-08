<?php

declare(strict_types=1);

namespace App\Features\Attendance\Support;

use Carbon\CarbonInterface;
use Illuminate\Support\Facades\DB;

final class PartitionManager
{
    public const TABLE = 'attendances';

    /**
     * Crea (si no existen) las particiones mensuales del rango, ambos extremos incluidos.
     * Los nombres se generan solo desde fechas, nunca desde entrada externa.
     */
    public static function ensureRange(CarbonInterface $from, CarbonInterface $to): void
    {
        $cursor = $from->copy()->startOfMonth();
        $end = $to->copy()->startOfMonth();

        while ($cursor->lessThanOrEqualTo($end)) {
            $next = $cursor->copy()->addMonth();

            DB::unprepared(sprintf(
                "CREATE TABLE IF NOT EXISTS %s_%s PARTITION OF %s FOR VALUES FROM ('%s') TO ('%s')",
                self::TABLE,
                $cursor->format('Y_m'),
                self::TABLE,
                $cursor->toDateString(),
                $next->toDateString(),
            ));

            $cursor = $next;
        }
    }
}