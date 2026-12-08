<?php

declare(strict_types=1);

namespace App\Features\Profile\Actions;

use App\Models\User;
use App\Support\Images\ImageSanitizer;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Storage;

final class UpdateProfilePhotoAction
{
    public function __invoke(User $user, UploadedFile $file): User
    {
        $jpeg = ImageSanitizer::toJpeg((string) $file->get());

        $path = 'profile-photos/'.bin2hex(random_bytes(16)).'.jpg';
        Storage::disk('local')->put($path, $jpeg);

        $previous = $user->photo_path;
        $user->forceFill(['photo_path' => $path, 'photo_updated_at' => now()])->save();

        if ($previous !== null) {
            Storage::disk('local')->delete($previous);
        }

        return $user;
    }
}