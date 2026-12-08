<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('modules', function (Blueprint $table): void {
            $table->id();
            $table->string('name', 150);
            $table->foreignId('teacher_id')->constrained('users')->restrictOnDelete();
            $table->string('classroom', 60)->nullable();
            $table->string('schedule_text', 120)->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestampsTz();

            $table->index('teacher_id');
        });

        Schema::create('enrollments', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('module_id')->constrained()->cascadeOnDelete();
            $table->foreignId('student_id')->constrained('users')->cascadeOnDelete();
            $table->date('enrolled_at');
            $table->string('status', 12)->default('ACTIVE');
            $table->timestampsTz();

            $table->unique(['module_id', 'student_id']);
            $table->index('student_id');
        });

        DB::statement(<<<'SQL'
            ALTER TABLE enrollments
                ADD CONSTRAINT enrollments_status_check CHECK (status IN ('ACTIVE', 'WITHDRAWN'))
        SQL);

        Schema::create('class_sessions', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('module_id')->constrained()->restrictOnDelete();
            $table->date('session_date');
            $table->timestampTz('starts_at');
            $table->timestampTz('ends_at');
            $table->string('status', 12)->default('SCHEDULED');
            $table->timestampTz('opened_at')->nullable();
            $table->timestampTz('closed_at')->nullable();
            $table->foreignId('opened_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestampsTz();

            $table->unique(['module_id', 'starts_at']);
            $table->index(['session_date', 'status']);
            $table->index('module_id');
        });

        DB::statement(<<<'SQL'
            ALTER TABLE class_sessions
                ADD CONSTRAINT class_sessions_status_check
                    CHECK (status IN ('SCHEDULED', 'OPEN', 'CLOSED')),
                ADD CONSTRAINT class_sessions_time_check CHECK (ends_at > starts_at)
        SQL);
    }

    public function down(): void
    {
        Schema::dropIfExists('class_sessions');
        Schema::dropIfExists('enrollments');
        Schema::dropIfExists('modules');
    }
};