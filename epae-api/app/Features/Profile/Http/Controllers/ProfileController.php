<?php

declare(strict_types=1);

namespace App\Features\Profile\Http\Controllers;

use App\Features\Profile\Actions\BuildProfileAction;
use App\Features\Profile\Actions\RemoveProfilePhotoAction;
use App\Features\Profile\Actions\UpdateProfilePhotoAction;
use App\Features\Profile\Http\Requests\UploadPhotoRequest;
use App\Support\Api\ApiException;
use App\Support\Api\ApiResponse;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Http\Response;
use Illuminate\Support\Facades\Storage;
use Symfony\Component\HttpFoundation\StreamedResponse;

final class ProfileController
{
    public function show(Request $request, BuildProfileAction $action): JsonResponse
    {
        return ApiResponse::data($action($request->user()));
    }

    public function photo(Request $request): StreamedResponse
    {
        $user = $request->user();
        $path = $user?->photo_path;
        $disk = Storage::disk('local');

        if ($path === null || ! $disk->exists($path)) {
            throw ApiException::notFound('No tienes foto de perfil.');
        }

        $stream = $disk->readStream($path);

        if ($stream === false) {
            throw ApiException::notFound('No se pudo leer la foto de perfil.');
        }

        $fullPath = $disk->path($path);
        $detectedMime = is_file($fullPath) ? mime_content_type($fullPath) : false;
        $mimeType = is_string($detectedMime) && $detectedMime !== '' ? $detectedMime : 'image/jpeg';

        return new StreamedResponse(
            static function () use ($stream): void {
                if (is_resource($stream)) {
                    fpassthru($stream);
                    fclose($stream);
                }
            },
            200,
            [
                'Content-Type' => $mimeType,
                'Content-Disposition' => 'inline',
                'Cache-Control' => 'private, max-age=3600',
            ]
        );
    }

    public function uploadPhoto(UploadPhotoRequest $request, UpdateProfilePhotoAction $action): JsonResponse
    {
        $user = $action($request->user(), $request->file('photo'));

        return ApiResponse::data([
            'has_photo' => true,
            'photo_updated_at' => $user->photo_updated_at?->toIso8601String(),
        ]);
    }

    public function deletePhoto(Request $request, RemoveProfilePhotoAction $action): Response
    {
        $action($request->user());

        return ApiResponse::noContent();
    }
}