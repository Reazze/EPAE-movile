<?php

declare(strict_types=1);

namespace App\Features\Auth\Actions;

use App\Enums\UserRole;
use App\Features\Auth\Support\TokenIssuer;
use App\Models\User;
use App\Support\Api\ApiException;
use App\Support\Audit\AuditLogger;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

final class LoginAction
{
    private static ?string $dummyHash = null;

    public function __construct(private readonly TokenIssuer $tokens) {}

    /**
     * @return array{access_token: string, refresh_token: string, user: User, device_just_bound: bool}
     */
    public function __invoke(
        string $dni,
        string $password,
        string $deviceUid,
        ?string $deviceName,
        ?string $userAgent,
    ): array {
        $user = User::query()->where('dni', $dni)->first();

        // Se verifica siempre una contraseña (aunque el DNI no exista) para
        // que el tiempo de respuesta no revele qué DNI están registrados.
        $passwordOk = Hash::check(
            $password,
            $user?->password ?? (self::$dummyHash ??= Hash::make(Str::random(32))),
        );

        if ($user === null || ! $passwordOk || ! $user->is_active) {
            AuditLogger::log('auth.login_failed', meta: ['dni_hash' => substr(hash('sha256', $dni), 0, 16)]);

            throw ApiException::unauthorized('DNI o contraseña incorrectos.');
        }

        if (! in_array($user->role, [UserRole::Student, UserRole::Teacher], true)) {
            throw ApiException::forbidden('Esta cuenta no puede usar la app móvil.');
        }

        $justBound = $this->bindDevice($user, $deviceUid, $deviceName);

        $user->forceFill(['last_login_at' => now()])->save();
        AuditLogger::log('auth.login', $user, $user);

        return [
            ...$this->tokens->issue($user, $deviceUid, $userAgent),
            'user' => $user,
            'device_just_bound' => $justBound,
        ];
    }

    private function bindDevice(User $user, string $deviceUid, ?string $deviceName): bool
    {
        if ($user->registered_device_uid !== null) {
            $this->assertSameDevice($user, $deviceUid, $deviceName);

            return false;
        }

        // Vinculación atómica: si dos logins compiten, solo uno la logra.
        $bound = User::query()
            ->whereKey($user->getKey())
            ->whereNull('registered_device_uid')
            ->update([
                'registered_device_uid' => $deviceUid,
                'registered_device_name' => $deviceName,
                'device_bound_at' => now(),
            ]);

        if ($bound === 1) {
            AuditLogger::log('device.bound', $user, $user, ['device_name' => $deviceName]);

            return true;
        }

        $user->refresh();
        $this->assertSameDevice($user, $deviceUid, $deviceName);

        return false;
    }

    private function assertSameDevice(User $user, string $deviceUid, ?string $deviceName): void
    {
        if (! hash_equals((string) $user->registered_device_uid, $deviceUid)) {
            AuditLogger::log('device.mismatch', $user, $user, ['device_name' => $deviceName]);

            throw ApiException::deviceMismatch();
        }
    }
}