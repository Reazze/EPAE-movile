<?php

use App\Http\Middleware\ForceJsonResponse;
use App\Http\Middleware\SecurityHeaders;
use App\Support\Api\ApiException;
use App\Support\Api\ApiResponse;
use Illuminate\Auth\AuthenticationException;
use Illuminate\Foundation\Application;
use Illuminate\Foundation\Configuration\Exceptions;
use Illuminate\Foundation\Configuration\Middleware;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\HttpKernel\Exception\AccessDeniedHttpException;
use Symfony\Component\HttpKernel\Exception\HttpExceptionInterface;
use Symfony\Component\HttpKernel\Exception\NotFoundHttpException;
use Symfony\Component\HttpKernel\Exception\TooManyRequestsHttpException;
use App\Http\Middleware\EnsureMobileDevice;
use App\Http\Middleware\EnsureRole;

return Application::configure(basePath: dirname(__DIR__))
    ->withRouting(
        api: __DIR__.'/../routes/api.php',
        commands: __DIR__.'/../routes/console.php',
        health: '/up',
    )
    ->withMiddleware(function (Middleware $middleware): void {
        $middleware->api(prepend: [
            ForceJsonResponse::class,
            SecurityHeaders::class,
        ]);
                $middleware->alias([
            'mobile.device' => EnsureMobileDevice::class,
            'role' => EnsureRole::class,
        ]);
        $middleware->throttleApi();
    })
    ->withExceptions(function (Exceptions $exceptions): void {
        $exceptions->shouldRenderJsonWhen(static fn () => true);
        $exceptions->dontReport(ApiException::class);

        $exceptions->render(static fn (AuthenticationException $e) => ApiResponse::error(401, 'Sesión expirada.', 'TOKEN_EXPIRED'));

        $exceptions->render(static fn (ValidationException $e) => ApiResponse::error(
            422,
            $e->validator->errors()->first() ?: 'Datos inválidos.',
            null,
            ['errors' => $e->errors()],
        ));

        $exceptions->render(static fn (AccessDeniedHttpException $e) => ApiResponse::error(403, 'No tienes permisos para esta acción.', 'FORBIDDEN'));

        $exceptions->render(static fn (NotFoundHttpException $e) => ApiResponse::error(404, 'Recurso no encontrado.'));

        $exceptions->render(static fn (TooManyRequestsHttpException $e) => response()->json(
            ['message' => 'Demasiados intentos. Inténtalo más tarde.', 'code' => 'TOO_MANY_REQUESTS'],
            429,
            $e->getHeaders(),
        ));

        $exceptions->render(static function (Throwable $e): ?JsonResponse {
            if (config('app.debug')) {
                return null;
            }

            $status = $e instanceof HttpExceptionInterface ? $e->getStatusCode() : 500;

            return ApiResponse::error(
                $status,
                $status >= 500 ? 'Error interno del servidor.' : 'Solicitud no válida.',
            );
        });

        $exceptions->respond(static function (Response $response, Throwable $e, Request $request): Response {
            if ($request->is('api/*')) {
                $response->headers->set('X-Content-Type-Options', 'nosniff');
                $response->headers->set('X-Frame-Options', 'DENY');
                $response->headers->set('Referrer-Policy', 'no-referrer');
                $response->headers->set('Content-Security-Policy', "default-src 'none'; frame-ancestors 'none'");
                $response->headers->set('Cross-Origin-Resource-Policy', 'same-origin');
                $response->headers->set('Cache-Control', 'no-store');
                $response->headers->remove('X-Powered-By');
            }

            return $response;
        });
    })->create();
