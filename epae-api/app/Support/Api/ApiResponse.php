<?php

declare(strict_types=1);

namespace App\Support\Api;

use Illuminate\Http\JsonResponse;
use Illuminate\Http\Response;

final class ApiResponse
{
    public static function data(mixed $data, int $status = 200): JsonResponse
    {
        return response()->json(['data' => $data], $status);
    }

    public static function noContent(): Response
    {
        return response()->noContent();
    }

    /**
     * @param  array<string, mixed>  $extra
     */
    public static function error(
        int $status,
        string $message,
        ?string $code = null,
        array $extra = [],
    ): JsonResponse {
        $body = ['message' => $message];
        if ($code !== null) {
            $body['code'] = $code;
        }

        return response()->json($body + $extra, $status);
    }
}
