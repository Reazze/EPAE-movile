<?php

declare(strict_types=1);

namespace App\Features\Auth\Actions;

use App\Features\Auth\Models\RefreshToken;
use App\Features\Auth\Support\TokenIssuer;
use App\Models\User;
use App\Support\Api\ApiException;
use App\Support\Audit\AuditLogger;

final class RefreshSessionAction
{
    public function __construct(private readonly TokenIssuer $tokens) {}

    /**
     * @return array{access_token: string, refresh_token: string}
     */
    public function __invoke(string $plainToken, string $deviceUid, ?string $userAgent): array
    {
        $record = RefreshToken::query()->where('token_hash', hash('sha256', $plainToken))->first();

        if ($record === null || $record->revoked_at !== null || $record->expires_at->isPast()) {
            throw ApiException::unauthorized('Sesión expirada.', 'REFRESH_INVALID');
        }

        $user = User::query()->find($record->user_id);
        if ($user === null || ! $user->is_active) {
            throw ApiException::unauthorized('Sesión expirada.', 'REFRESH_INVALID');
        }

        $registered = (string) $user->registered_device_uid;
        if ($registered === '' || ! hash_equals($registered, $deviceUid) || ! hash_equals($record->device_uid, $deviceUid)) {
            throw ApiException::deviceMismatch();
        }

        $claimed = RefreshToken::query()
            ->whereKey($record->getKey())
            ->whereNull('used_at')
            ->update(['used_at' => now()]);

        if ($claimed === 0) {
            RefreshToken::query()->where('family_id', $record->family_id)->update(['revoked_at' => now()]);
            $user->tokens()->delete();
            AuditLogger::log('auth.refresh_reuse', $user, $user, ['family_id' => $record->family_id]);

            throw ApiException::unauthorized('Sesión expirada.', 'REFRESH_INVALID');
        }

        return $this->tokens->issue($user, $deviceUid, $userAgent, $record->family_id);
    }
}