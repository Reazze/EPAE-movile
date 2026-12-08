<?php

declare(strict_types=1);

namespace App\Console\Commands;

use App\Features\Auth\Models\RefreshToken;
use App\Models\User;
use App\Support\Audit\AuditLogger;
use Illuminate\Console\Command;

class ResetDeviceBinding extends Command
{
    protected $signature = 'epae:reset-device {dni : DNI del usuario}';

    protected $description = 'Desvincula el dispositivo de un usuario y cierra sus sesiones.';

    public function handle(): int
    {
        $user = User::query()->where('dni', $this->argument('dni'))->first();

        if ($user === null) {
            $this->error('No existe un usuario con ese DNI.');

            return self::FAILURE;
        }

        $user->forceFill([
            'registered_device_uid' => null,
            'registered_device_name' => null,
            'device_bound_at' => null,
        ])->save();

        $user->tokens()->delete();
        RefreshToken::query()->where('user_id', $user->id)->update(['revoked_at' => now()]);
        AuditLogger::log('device.reset', $user, $user, ['via' => 'cli']);

        $this->info('Dispositivo desvinculado. Podrá vincular uno nuevo al iniciar sesión.');

        return self::SUCCESS;
    }
}