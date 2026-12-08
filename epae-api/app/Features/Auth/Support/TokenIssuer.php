<?php

declare(strict_types=1);

namespace App\Features\Auth\Support;

use App\Features\Auth\Models\RefreshToken;
use App\Models\User;
use Illuminate\Support\Str;

final class TokenIssuer
{
    /**
     * @return array{access_token: string, refresh_token: string}
     */
    public function issue(User $user, string $deviceUid, ?string $userAgent, ?string $familyId = null): array
    {
        $accessTtl = (int) config('epae.auth.access_token_ttl_minutes');
        $refreshTtl = (int) config('epae.auth.refresh_token_ttl_days');

        $access = $user->createToken('mobile', ['*'], now()->addMinutes($accessTtl))->plainTextToken;

        $refresh = 'rt_'.bin2hex(random_bytes(32));

        RefreshToken::query()->create([
            'user_id' => $user->getKey(),
            'token_hash' => hash('sha256', $refresh),
            'family_id' => $familyId ?? (string) Str::uuid(),
            'device_uid' => $deviceUid,
            'expires_at' => now()->addDays($refreshTtl),
            'user_agent' => $userAgent !== null ? Str::limit($userAgent, 250, '') : null,
        ]);

        return ['access_token' => $access, 'refresh_token' => $refresh];
    }
}