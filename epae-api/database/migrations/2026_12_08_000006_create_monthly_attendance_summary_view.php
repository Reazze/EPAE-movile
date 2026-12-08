<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    public function up(): void
    {
        DB::unprepared(<<<'SQL'
            CREATE MATERIALIZED VIEW mv_monthly_attendance_summary AS
            SELECT a.student_id,
                   cs.module_id,
                   date_trunc('month', a.session_date)::date AS month,
                   COUNT(*) FILTER (WHERE a.status = 'ON_TIME') AS on_time_count,
                   COUNT(*) FILTER (WHERE a.status = 'LATE')    AS late_count,
                   COUNT(*) FILTER (WHERE a.status = 'ABSENT')  AS absent_count
            FROM attendances a
            JOIN class_sessions cs ON cs.id = a.session_id
            GROUP BY a.student_id, cs.module_id, date_trunc('month', a.session_date)::date
            WITH DATA
        SQL);

        DB::unprepared(<<<'SQL'
            CREATE UNIQUE INDEX mv_monthly_attendance_summary_pk
                ON mv_monthly_attendance_summary (student_id, module_id, month)
        SQL);
    }

    public function down(): void
    {
        DB::unprepared('DROP MATERIALIZED VIEW IF EXISTS mv_monthly_attendance_summary');
    }
};