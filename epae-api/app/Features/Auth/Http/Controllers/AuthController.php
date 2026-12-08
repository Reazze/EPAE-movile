<?php

declare(strict_types=1);

namespace App\Features\Auth\Http\Controllers;

use App\Features\Auth\Actions\LoginAction;
use App\Features\Auth\Actions\LogoutAction;
use App\Features\Auth\Actions\RefreshSessionAction;
use App\Features\Auth\Http\Requests\LoginRequest;
use App\Features\Auth\Http\Requests\RefreshRequest;
use App\Features\Auth\Http\Resources\UserResource;
use App\Support\Api\ApiResponse;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Http\Response;

final class AuthController
{
    public function login(LoginRequest $request, LoginAction $action): JsonResponse
    {
        $data = $request->validated();

        $result = $action(
            dni: $data['dni'],
            password: $data['password'],
            deviceUid: $data['device_uid'],
            deviceName: $data['device_name'] ?? null,
            userAgent: $request->userAgent(),
        );

        return ApiResponse::data([
            'access_token' => $result['access_token'],
            'refresh_token' => $result['refresh_token'],
            'user' => UserResource::make($result['user'])->resolve(),
            'device_just_bound' => $result['device_just_bound'],
        ]);
    }

    public function refresh(RefreshRequest $request, RefreshSessionAction $action): JsonResponse
    {
        return ApiResponse::data($action(
            $request->validated('refresh_token'),
            (string) $request->header('X-Device-UID', ''),
            $request->userAgent(),
        ));
    }

    public function me(Request $request): JsonResponse
    {
        return ApiResponse::data(UserResource::make($request->user())->resolve());
    }

    public function logout(Request $request, LogoutAction $action): Response
    {
        $action($request->user(), (string) $request->header('X-Device-UID', ''));

        return ApiResponse::noContent();
    }
}