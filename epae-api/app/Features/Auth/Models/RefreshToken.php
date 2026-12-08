<?php

declare(strict_types=1);

namespace App\Features\Auth\Models;

use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\MassPrunable;
use Illuminate\Database\Eloquent\Model;

class RefreshToken extends Model
{
    use MassPrunable;

    public $timestamps = false;

    /** @var list<string> */
    protected $fillable = ['user_id', 'token_hash', 'family_id', 'device_uid', 'expires_at', 'user_agent'];

    /**
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'expires_at' => 'datetime',
            'used_at' => 'datetime',
            'revoked_at' => 'datetime',
            'created_at' => 'datetime',
        ];
    }

    /** @return Builder<static> */
    public function prunable(): Builder
    {
        return static::query()->where('expires_at', '<', now()->subDays(7));
    }
}