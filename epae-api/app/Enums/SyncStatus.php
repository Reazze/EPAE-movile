<?php

declare(strict_types=1);

namespace App\Enums;

enum SyncStatus: string
{
    case Online = 'ONLINE';
    case OfflineSynced = 'OFFLINE_SYNCED';
}
