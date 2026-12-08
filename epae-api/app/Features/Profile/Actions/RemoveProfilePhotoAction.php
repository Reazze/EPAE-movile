<?php

declare(strict_types=1);

namespace App\Features\Profile\Actions;

use App\Models\User;
use Illuminate\Support\Facades\Storage;

final class RemoveProfilePhotoAction
{
    public function __invoke(User $user): void
    {
        $previous = $user->photo_path;

        $user->forceFill(['photo_path' => null, 'photo_updated_at' => null])->save();

        if ($previous !== null) {
            Storage::disk('local')->delete($previous);
        }
    }
}