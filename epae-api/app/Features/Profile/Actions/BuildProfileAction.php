<?php

declare(strict_types=1);

namespace App\Features\Profile\Actions;

use App\Enums\UserRole;
use App\Features\Profile\Models\StudentProfile;
use App\Features\Profile\Models\TeacherProfile;
use App\Features\Sessions\Models\Module;
use App\Models\User;
use Illuminate\Database\Eloquent\Builder;

final class BuildProfileAction
{
    /**
     * @return array<string, mixed>
     */
    public function __invoke(User $user): array
    {
        $base = [
            'id' => $user->id,
            'dni' => $user->dni,
            'full_name' => $user->full_name,
            'role' => $user->role->value,
            'email' => $user->email,
            'phone' => $user->phone,
            'birth_date' => $user->birth_date?->toDateString(),
            'address' => $user->address,
            'has_photo' => $user->photo_path !== null,
            'photo_updated_at' => $user->photo_updated_at?->toIso8601String(),
        ];

        return $user->role === UserRole::Teacher
            ? $base + ['teacher' => $this->teacher($user)]
            : $base + ['student' => $this->student($user)];
    }

    /**
     * @return array<string, mixed>
     */
    private function teacher(User $user): array
    {
        $profile = TeacherProfile::query()->find($user->id);

        $modules = Module::query()
            ->where('teacher_id', $user->id)
            ->where('is_active', true)
            ->withCount(['enrollments as student_count' => fn (Builder $q) => $q->where('status', 'ACTIVE')])
            ->orderBy('name')
            ->get();

        return [
            'employee_code' => $profile?->employee_code,
            'specialty' => $profile?->specialty,
            'position' => $profile?->position,
            'hired_since' => $profile?->hired_since?->toDateString(),
            'modules' => $modules->map(static fn (Module $m): array => [
                'module_id' => (string) $m->id,
                'module_name' => $m->name,
                'classroom' => $m->classroom,
                'schedule' => $m->schedule_text,
                'student_count' => (int) $m->getAttribute('student_count'),
            ])->all(),
        ];
    }

    /**
     * @return array<string, mixed>
     */
    private function student(User $user): array
    {
        $profile = StudentProfile::query()->find($user->id);

        $modules = Module::query()
            ->whereHas('enrollments', fn (Builder $q) => $q
                ->where('student_id', $user->id)
                ->where('status', 'ACTIVE'))
            ->with('teacher:id,full_name')
            ->orderBy('name')
            ->get();

        return [
            'student_code' => $profile?->student_code,
            'program' => $profile?->program,
            'cycle' => $profile?->cycle,
            'enrollment_status' => $profile?->enrollment_status,
            'enrolled_since' => $profile?->enrolled_since?->toDateString(),
            'modules' => $modules->map(static fn (Module $m): array => [
                'module_id' => (string) $m->id,
                'module_name' => $m->name,
                'classroom' => $m->classroom,
                'schedule' => $m->schedule_text,
                'teacher_name' => $m->teacher->full_name,
            ])->all(),
        ];
    }
}