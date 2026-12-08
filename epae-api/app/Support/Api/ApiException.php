<?php

declare(strict_types=1);

namespace App\Support\Api;

use Illuminate\Http\JsonResponse;
use RuntimeException;

class ApiException extends RuntimeException
{
    public function __construct(
        string $message,
        private readonly int $status = 422,
        private readonly ?string $errorCode = null,
    ) {
        parent::__construct($message);
    }

    public static function unauthorized(string $message, ?string $code = null): self
    {
        return new self($message, 401, $code);
    }

    public static function deviceMismatch(): self
    {
        return new self('Este dispositivo no coincide con el registrado.', 403, 'DEVICE_MISMATCH');
    }

    public static function forbidden(string $message = 'No tienes permisos para esta acción.'): self
    {
        return new self($message, 403, 'FORBIDDEN_ROLE');
    }

    public static function notFound(string $message = 'Recurso no encontrado.', ?string $code = null): self
    {
        return new self($message, 404, $code);
    }

    public static function conflict(string $message, ?string $code = null): self
    {
        return new self($message, 409, $code);
    }

    public static function unprocessable(string $message, ?string $code = null): self
    {
        return new self($message, 422, $code);
    }

    public function render(): JsonResponse
    {
        return ApiResponse::error($this->status, $this->getMessage(), $this->errorCode);
    }
}
