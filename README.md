# SIS Shared Demo Data (Demo-Only Export)

Read-only export of **all 35 tables** (including Faculty Evaluation and QR Attendance schemas) from the Student Information System demo dataset (`sis.sqlite`), filtered strictly to demo accounts (`.demo` and `.local` only; all real user accounts and records excluded).

---

## Quick Start (Import)

- **SQLite CLI:**
  ```sh
  sqlite3 sis-demo.sqlite < demo-data.sql
  ```
- **CSV Import:** One UTF-8 CSV per table (`<table>.csv`, 35 files total).

---

## Demo Accounts List (11 Users in `users.csv`)

| ID | Role | Name | Email (Login) | Documented Password / Auth Note |
| ---: | --- | --- | --- | --- |
| 1 | `super_admin` | Super Admin | `superadmin@sis.local` | Starting password `ChangeMe123` (or local seed password) |
| 5 | `student` | Maria Santos | `maria.santos@student.demo` | `Student123` |
| 7 | `student` | Paolo Garcia | `paolo.garcia@student.demo` | `Student123` |
| 11 | `super_admin` | Rosa Lopez | `superadmin.demo@sis.demo` | `SuperAdmin123` (staff 2FA dev code: `123456`) |
| 12 | `admin` | Ana Cruz | `registrar@sis.demo` | `Admin123` (staff 2FA dev code: `123456`) |
| 14 | `instructor` | Prof. Cruz | `prof.cruz@sis.demo` | `Staff123` (staff 2FA dev code: `123456`) |
| 16 | `chair` | Dr. Villanueva | `chair.bsit@sis.demo` | `Staff123` (staff 2FA dev code: `123456`) |
| 17 | `cashier` | Lorna Dizon | `cashier@sis.demo` | `Staff123` (staff 2FA dev code: `123456`) |
| 35 | `student` | Sofia Aquino | `sofia.aquino@student.demo` | `Student123` |
| 36 | `student` | Rafael Torres | `rafael.torres@student.demo` | `Student123` |
| 37 | `student` | Trisha Lim | `trisha.lim@student.demo` | `Student123` |

---

## Tables Included (35 Tables)

| Table | Rows |
| --- | ---: |
| `app_meta` | 2 |
| `attendance_records` | 0 |
| `attendance_sessions` | 0 |
| `audit_log` | 221 |
| `course_prerequisites` | 77 |
| `courses` | 109 |
| `curricula` | 5 |
| `curriculum_courses` | 167 |
| `email_codes` | 6 |
| `enlistment_windows` | 4 |
| `enrollments` | 706 |
| `eval_answers` | 65 |
| `eval_periods` | 1 |
| `eval_questions` | 13 |
| `eval_responses` | 5 |
| `eval_submissions` | 5 |
| `exam_schedules` | 122 |
| `holds` | 4 |
| `login_attempts` | 1 |
| `mail_outbox` | 10 |
| `password_resets` | 0 |
| `payments` | 18 |
| `profile_requests` | 4 |
| `programs` | 4 |
| `registrations` | 26 |
| `rooms` | 10 |
| `section_meetings` | 438 |
| `sections` | 253 |
| `status_history` | 0 |
| `student_documents` | 170 |
| `students` | 46 |
| `terms` | 6 |
| `users` | 11 |
| `verifications` | 16 |
| `waitlist` | 2 |
