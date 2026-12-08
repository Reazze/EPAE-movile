<?php

declare(strict_types=1);

namespace App\Features\Profile\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

final class UploadPhotoRequest extends FormRequest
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
            'photo' => [
                'required',
                'file',
                'mimes:jpg,jpeg,png',
                'max:'.(int) config('epae.uploads.profile_photo_max_kb'),
            ],
        ];
    }

    /**
     * @return array<string, string>
     */
    public function messages(): array
    {
        return [
            'photo.required' => 'Selecciona una imagen.',
            'photo.mimes' => 'La foto debe ser una imagen JPG o PNG.',
            'photo.max' => 'La foto supera los 2 MB permitidos.',
        ];
    }
}