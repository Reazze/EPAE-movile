<?php

declare(strict_types=1);

namespace App\Enums;

enum AttendanceStatus: string
{
    case OnTime = 'ON_TIME';
    case Late = 'LATE';
    case Absent = 'ABSENT';

    /** Solo las faltas y tardanzas se pueden justificar. */
    public function isJustifiable(): bool
    {
        return $this !== self::OnTime;
    }
}
