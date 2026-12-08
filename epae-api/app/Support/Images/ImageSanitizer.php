<?php

declare(strict_types=1);

namespace App\Support\Images;

use App\Support\Api\ApiException;

final class ImageSanitizer
{
    private const MAX_PIXELS = 25_000_000;

    public static function toJpeg(string $binary, int $maxSide = 1024, int $quality = 85): string
    {
        $info = @getimagesizefromstring($binary);
        if ($info === false || ! in_array($info[2], [IMAGETYPE_JPEG, IMAGETYPE_PNG], true)) {
            throw ApiException::unprocessable('La imagen debe ser JPG o PNG.');
        }
        if ($info[0] * $info[1] > self::MAX_PIXELS) {
            throw ApiException::unprocessable('La imagen es demasiado grande.');
        }

        $source = @imagecreatefromstring($binary);
        if ($source === false) {
            throw ApiException::unprocessable('No se pudo procesar la imagen.');
        }

        $width = imagesx($source);
        $height = imagesy($source);
        $scale = min(1.0, $maxSide / max($width, $height));
        $newWidth = max(1, (int) round($width * $scale));
        $newHeight = max(1, (int) round($height * $scale));

        $canvas = imagecreatetruecolor($newWidth, $newHeight);
        imagefill($canvas, 0, 0, (int) imagecolorallocate($canvas, 255, 255, 255));
        imagecopyresampled($canvas, $source, 0, 0, 0, 0, $newWidth, $newHeight, $width, $height);

        ob_start();
        imagejpeg($canvas, null, $quality);

        return (string) ob_get_clean();
    }
}