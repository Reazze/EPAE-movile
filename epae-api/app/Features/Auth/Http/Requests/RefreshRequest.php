<?php

declare(strict_types=1);

namespace App\Features\Auth\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

final class RefreshRequest extends FormRequest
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
        return ['refresh_token' => ['required', 'string', 'max:200']];
    }
}