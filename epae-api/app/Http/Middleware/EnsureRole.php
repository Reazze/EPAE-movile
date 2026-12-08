<?php

declare(strict_types=1);

namespace App\Http\Middleware;

use App\Enums\UserRole;
use App\Support\Api\ApiException;
use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

final class EnsureRole
{
    public function handle(Request $request, Closure $next, string ...$roles): Response
    {
        $allowed = array_map(static fn (string $role): UserRole => UserRole::from($role), $roles);
        $user = $request->user();

        if ($user === null || ! in_array($user->role, $allowed, true)) {
            throw ApiException::forbidden();
        }

        return $next($request);
    }
}