<?php

declare(strict_types=1);

namespace App\Models;

use App\Enums\UserRole;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use HasApiTokens;

    /** @var list<string> */
    protected $fillable = [
        'role',
        'dni',
        'full_name',
        'email',
        'phone',
        'birth_date',
        'address',
        'password',
        'is_active',
    ];

    /** @var list<string> */
    protected $hidden = ['password', 'registered_device_uid'];

    /**
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'role' => UserRole::class,
            'password' => 'hashed',
            'birth_date' => 'date',
            'is_active' => 'boolean',
            'device_bound_at' => 'datetime',
            'photo_updated_at' => 'datetime',
            'last_login_at' => 'datetime',
        ];
    }
}