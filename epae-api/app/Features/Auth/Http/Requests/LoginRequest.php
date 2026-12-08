<?php

declare(strict_types=1);

namespace App\Features\Auth\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

final class LoginRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /**
     * @return array<string, list<string>>
     */
    public function rules(): array
    {
        return [
            'dni' => ['required', 'string', 'regex:/^[0-9]{8}$/'],
            'password' => ['required', 'string', 'max:128'],
            'device_uid' => ['required', 'string', 'min:8', 'max:64', 'regex:/^[A-Za-z0-9._-]+$/'],
            'device_name' => ['nullable', 'string', 'max:100'],
            'platform' => ['nullable', 'in:android,ios'],
        ];
    }

    /**
     * @return array<string, string>
     */
    public function messages(): array
    {
        return [
            'dni.required' => 'Ingresa tu DNI.',
            'dni.regex' => 'El DNI debe tener 8 dígitos.',
            'password.required' => 'Ingresa tu contraseña.',
            'device_uid.required' => 'Falta el identificador del dispositivo.',
            'device_uid.regex' => 'El identificador del dispositivo no es válido.',
        ];
    }
}