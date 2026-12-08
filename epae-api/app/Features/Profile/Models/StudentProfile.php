<?php

declare(strict_types=1);

namespace App\Features\Profile\Models;

use Illuminate\Database\Eloquent\Model;

class StudentProfile extends Model
{
    protected $primaryKey = 'user_id';

    public $incrementing = false;

    /** @var list<string> */
    protected $fillable = [
        'user_id',
        'student_code',
        'program',
        'cycle',
        'enrollment_status',
        'enrolled_since',
    ];

    /**
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return ['enrolled_since' => 'date'];
    }
}