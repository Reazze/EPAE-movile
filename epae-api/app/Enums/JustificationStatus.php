<?php

declare(strict_types=1);

namespace App\Enums;

enum JustificationStatus: string
{
    case Pending = 'PENDING';
    case Approved = 'APPROVED';
    case Rejected = 'REJECTED';

    public function isResolved(): bool
    {
        return $this !== self::Pending;
    }
}
