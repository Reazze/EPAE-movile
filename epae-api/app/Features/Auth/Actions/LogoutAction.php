<?php

declare(strict_types=1);

namespace App\Features\Auth\Actions;

use App\Features\Auth\Models\RefreshToken;
use App\Models\User;
use App\Support\Audit\AuditLogger;
use Laravel\Sanctum\PersonalAccessToken;

final class LogoutAction
{
    public function __invoke(User $user, string $deviceUid): void
    {
        $token = $user->currentAccessToken();
        if ($token instanceof PersonalAccessToken) {
            $token->delete();
        }

        RefreshToken::query()
            ->where('user_id', $user->getKey())
            ->where('device_uid', $deviceUid)
            ->whereNull('revoked_at')
            ->update(['revoked_at' => now()]);

        AuditLogger::log('auth.logout', $user, $user);
    }
}