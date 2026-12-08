<?php

declare(strict_types=1);

namespace App\Enums;

enum AttendanceSource: string
{
    case Qr = 'QR';
    case Manual = 'MANUAL';
    case Teacher = 'TEACHER';

    /** Origen permitido desde el cliente móvil (nunca `Teacher`). */
    public static function fromClient(string $value): ?self
    {
        return match (strtoupper($value)) {
            'QR' => self::Qr,
            'MANUAL' => self::Manual,
            default => null,
        };
    }
}
