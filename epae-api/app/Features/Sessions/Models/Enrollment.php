<?php

declare(strict_types=1);

namespace App\Features\Sessions\Models;

use Illuminate\Database\Eloquent\Model;

class Enrollment extends Model
{
    /** @var list<string> */
    protected $fillable = ['module_id', 'student_id', 'enrolled_at', 'status'];

    /**
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return ['enrolled_at' => 'date'];
    }
}