<?php

declare(strict_types=1);

namespace App\Features\Profile\Models;

use Illuminate\Database\Eloquent\Model;

class TeacherProfile extends Model
{
    protected $primaryKey = 'user_id';

    public $incrementing = false;

    /** @var list<string> */
    protected $fillable = ['user_id', 'employee_code', 'specialty', 'position', 'hired_since'];

    /**
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return ['hired_since' => 'date'];
    }
}