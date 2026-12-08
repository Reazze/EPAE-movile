<?php

declare(strict_types=1);

namespace App\Http\Middleware;

use App\Models\User;
use App\Support\Api\ApiException;
use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

final class EnsureMobileDevice
{
    public function handle(Request $request, Closure $next): Response
    {
        /** @var User|null $user */
        $user = $request->user();

        if ($user === null || ! $user->is_active) {
            throw ApiException::unauthorized('Sesión expirada.', 'TOKEN_EXPIRED');
        }

        $deviceUid = (string) $request->header('X-Device-UID', '');
        $registered = $user->registered_device_uid;

        if ($registered === null || ! hash_equals($registered, $deviceUid)) {
            throw ApiException::deviceMismatch();
        }

        return $next($request);
    }
}