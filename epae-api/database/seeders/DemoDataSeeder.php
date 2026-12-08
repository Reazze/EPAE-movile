<?php

namespace Database\Seeders;

use App\Enums\UserRole;
use App\Features\Profile\Models\StudentProfile;
use App\Features\Profile\Models\TeacherProfile;
use App\Features\Sessions\Models\Enrollment;
use App\Features\Sessions\Models\Module;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class DemoDataSeeder extends Seeder
{
    private const MODULES = [
        ['Mecánica Automotriz', 'Taller 1', 'Lun y Mié 08:00–10:00'],
        ['Computación e Informática', 'Lab. 2', 'Mar y Jue 10:00–12:00'],
        ['Administración de Empresas', 'Aula 4', 'Vie 14:00–18:00'],
        ['Diseño Gráfico', 'Aula 5', 'Lun y Vie 16:00–18:00'],
    ];

    private const FILLER_STUDENTS = [
        'ANA LUCÍA TORRES',
        'LUIS ALBERTO MENDOZA',
        'ROSA MARÍA CAMPOS',
        'JORGE LUIS PAREDES',
        'LUCÍA FERNANDA ROJAS',
        'DIEGO ARMANDO SOTO',
        'CARMEN ROSA VEGA',
        'MIGUEL ÁNGEL RÍOS',
        'PAOLA ANDREA LUNA',
        'RAÚL ENRIQUE CASTRO',
    ];

    public function run(): void
    {
        $password = (string) config('epae.demo.password');

        DB::transaction(function () use ($password): void {
            $teacher = $this->upsertUser(
                '87654321',
                'MARÍA ELENA QUISPE ROJAS',
                UserRole::Teacher,
                'maria@example.com',
                '+51 964 123 456',
                '1985-09-03',
                'Av. Ferrocarril 456, Huancayo',
                $password,
            );

            TeacherProfile::query()->updateOrCreate(['user_id' => $teacher->id], [
                'employee_code' => 'DOC-0047',
                'specialty' => 'Mecánica Automotriz e Informática',
                'position' => 'Docente contratado',
                'hired_since' => '2021-03-01',
            ]);

            $students = [
                ['12345678', 'JOSÉ MANUEL PALOMINO BARBA', 'jose@example.com', '+51 987 654 321', '2000-04-12', 'Jr. Los Ángeles 123, Huancayo'],
                ['11111111', 'CARLOS TORRES LEÓN', 'carlos@example.com', '+51 955 222 333', '1999-01-20', 'Calle Real 789, El Tambo'],
            ];
            foreach (self::FILLER_STUDENTS as $i => $name) {
                $students[] = ['4000000'.$i, $name, null, null, null, null];
            }

            $studentUsers = [];
            foreach ($students as $i => [$dni, $name, $email, $phone, $birth, $address]) {
                $student = $this->upsertUser($dni, $name, UserRole::Student, $email, $phone, $birth, $address, $password);

                StudentProfile::query()->updateOrCreate(['user_id' => $student->id], [
                    'student_code' => sprintf('EPAE-2026-%04d', $i + 1),
                    'program' => 'Técnico Profesional',
                    'cycle' => 'II Ciclo',
                    'enrollment_status' => 'ACTIVE',
                    'enrolled_since' => '2026-03-16',
                ]);

                $studentUsers[] = $student;
            }

            // Carlos arranca con otro equipo vinculado para probar el bloqueo.
            User::query()
                ->where('dni', '11111111')
                ->whereNull('registered_device_uid')
                ->update([
                    'registered_device_uid' => 'otro-dispositivo-registrado',
                    'registered_device_name' => 'Equipo de otra persona',
                    'device_bound_at' => now(),
                ]);

            foreach (self::MODULES as [$name, $classroom, $schedule]) {
                $module = Module::query()->updateOrCreate(
                    ['name' => $name, 'teacher_id' => $teacher->id],
                    ['classroom' => $classroom, 'schedule_text' => $schedule, 'is_active' => true],
                );

                foreach ($studentUsers as $student) {
                    Enrollment::query()->updateOrCreate(
                        ['module_id' => $module->id, 'student_id' => $student->id],
                        ['enrolled_at' => '2026-03-16', 'status' => 'ACTIVE'],
                    );
                }
            }
        });
    }

    private function upsertUser(
        string $dni,
        string $name,
        UserRole $role,
        ?string $email,
        ?string $phone,
        ?string $birthDate,
        ?string $address,
        string $password,
    ): User {
        return User::query()->updateOrCreate(['dni' => $dni], [
            'role' => $role,
            'full_name' => $name,
            'email' => $email,
            'phone' => $phone,
            'birth_date' => $birthDate,
            'address' => $address,
            'password' => $password,
            'is_active' => true,
        ]);
    }
}