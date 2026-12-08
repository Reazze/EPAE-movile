<?php

declare(strict_types=1);

namespace App\Enums;

enum SessionStatus: string
{
    case Scheduled = 'SCHEDULED';
    case Open = 'OPEN';
    case Closed = 'CLOSED';
}
