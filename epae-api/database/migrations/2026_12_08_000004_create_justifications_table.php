<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('justifications', function (Blueprint $table): void {
            $table->id();
            $table->unsignedBigInteger('attendance_id');
            $table->date('attendance_date');
            $table->foreignId('student_id')->constrained('users')->restrictOnDelete();
            $table->text('reason');
            $table->string('attachment_path', 255)->nullable();
            $table->string('status', 10)->default('PENDING');
            $table->foreignId('reviewed_by')->nullable()->constrained('users')->nullOnDelete();
            $table->string('review_comment', 300)->nullable();
            $table->timestampTz('reviewed_at')->nullable();
            $table->timestampsTz();

            $table->unique(['attendance_id', 'attendance_date']);
            $table->index(['status', 'created_at']);
            $table->index('student_id');

            $table->foreign(['attendance_id', 'attendance_date'])
                ->references(['id', 'session_date'])
                ->on('attendances')
                ->restrictOnDelete();
        });

        DB::statement(<<<'SQL'
            ALTER TABLE justifications
                ADD CONSTRAINT justifications_status_check
                CHECK (status IN ('PENDING', 'APPROVED', 'REJECTED'))
        SQL);
    }

    public function down(): void
    {
        Schema::dropIfExists('justifications');
    }
};