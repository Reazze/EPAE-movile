<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('users', function (Blueprint $table): void {
            $table->id();
            $table->string('role', 20);
            $table->string('dni', 8)->unique();
            $table->string('full_name', 150);
            $table->string('email', 150)->nullable()->unique();
            $table->string('phone', 20)->nullable();
            $table->date('birth_date')->nullable();
            $table->string('address', 200)->nullable();
            $table->string('password');
            $table->string('registered_device_uid', 64)->nullable();
            $table->string('registered_device_name', 100)->nullable();
            $table->timestampTz('device_bound_at')->nullable();
            $table->string('photo_path', 255)->nullable();
            $table->timestampTz('photo_updated_at')->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestampTz('last_login_at')->nullable();
            $table->timestampsTz();

            $table->index('role');
        });

        DB::statement(<<<'SQL'
            ALTER TABLE users
                ADD CONSTRAINT users_role_check CHECK (role IN ('student', 'teacher', 'admin')),
                ADD CONSTRAINT users_dni_check CHECK (dni ~ '^[0-9]{8}$')
        SQL);

        Schema::create('student_profiles', function (Blueprint $table): void {
            $table->foreignId('user_id')->constrained()->cascadeOnDelete();
            $table->primary('user_id');
            $table->string('student_code', 30)->unique();
            $table->string('program', 150)->nullable();
            $table->string('cycle', 30)->nullable();
            $table->string('enrollment_status', 12)->default('ACTIVE');
            $table->date('enrolled_since')->nullable();
            $table->timestampsTz();
        });

        DB::statement(<<<'SQL'
            ALTER TABLE student_profiles
                ADD CONSTRAINT student_profiles_status_check
                CHECK (enrollment_status IN ('ACTIVE', 'SUSPENDED', 'GRADUATED'))
        SQL);

        Schema::create('teacher_profiles', function (Blueprint $table): void {
            $table->foreignId('user_id')->constrained()->cascadeOnDelete();
            $table->primary('user_id');
            $table->string('employee_code', 30)->unique();
            $table->string('specialty', 150)->nullable();
            $table->string('position', 100)->nullable();
            $table->date('hired_since')->nullable();
            $table->timestampsTz();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('teacher_profiles');
        Schema::dropIfExists('student_profiles');
        Schema::dropIfExists('users');
    }
};