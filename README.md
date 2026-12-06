# SIS Shared Demo Data (Full Export)

Read-only full export of **all 28 tables and all rows** from Jomer's Student Information System (`web/database/sis.sqlite`), packaged for other class groups building modules that plug into this SIS.

---

## Quick Start (Import)

- **SQLite CLI:**
  ```sh
  sqlite3 sis-demo.sqlite < demo-data.sql
  ```
- **DB Browser for SQLite:** Open DB Browser -> **File -> Import -> Database from SQL file...** -> select `demo-data.sql`.
- **CSV Import:** One UTF-8 CSV per table (`<table>.csv`, 28 files total, including `status_history.csv` with header only).
- **Note on `demo-data.sql` import:** `demo-data.sql` runs `PRAGMA foreign_keys = OFF;` around the transaction (matching standard `sqlite3 .dump` behavior) because `email_codes` in the source database contains 13 historical rows referencing previously deleted `users` IDs (`18, 22, 23, 24, 25, 27, 28`). All other 27 tables pass `PRAGMA foreign_key_check` with zero issues.

---

## Accounts List (All 23 Users in `users.csv`)

Passwords are shown **only** where documented in the project's own docs/seed files (`web/README.md`, `web/shared/config.php`, `web/database/seed-school.php`, `web/database/seed-sample.php`, `guide/src/7-Whats-New.html`).

| ID | Role | Name | Email (Login) | Documented Password / Auth Note |
| ---: | --- | --- | --- | --- |
| 1 | `super_admin` | Super Admin | `superadmin@sis.local` | Starting password `ChangeMe123` in `shared/config.php` (already changed on live DB; `must_change_password=0`) |
| 2 | `student` | kurt busbus | `kurtbusbus@gmail.com` | Not documented (user-set) |
| 3 | `admin` | kurt busbuss | `kurtbusbus1@gmail.com` | Not documented (user-set) |
| 4 | `student` | jomer busbus | `jomerbusbus@gmail.com` | Not documented (user-set) |
| 5 | `student` | Maria Santos | `maria.santos@student.demo` | `Student123` |
| 7 | `student` | Paolo Garcia | `paolo.garcia@student.demo` | `Student123` |
| 11 | `super_admin` | Rosa Lopez | `superadmin.demo@sis.demo` | `SuperAdmin123` (staff 2FA dev code: `123456`) |
| 12 | `admin` | Ana Cruz | `registrar@sis.demo` | `Admin123` (staff 2FA dev code: `123456`) |
| 14 | `instructor` | Prof. Cruz | `prof.cruz@sis.demo` | `Staff123` (staff 2FA dev code: `123456`) |
| 16 | `chair` | Dr. Villanueva | `chair.bsit@sis.demo` | `Staff123` (staff 2FA dev code: `123456`) |
| 17 | `cashier` | Lorna Dizon | `cashier@sis.demo` | `Staff123` (staff 2FA dev code: `123456`) |
| 19 | `student` | Jake Hanma | `hackerim871@gmail.com` | Not documented (user-set) |
| 26 | `student` | Test Mailer | `kurtbusbus1+sis@gmail.com` | Not documented (user-set) |
| 29 | `student` | Public Test | `kurtbusbus1+pub@gmail.com` | Not documented (user-set) |
| 30 | `student` | IvanRey Sercoso | `sercosoivanrey@gmail.com` | Not documented (user-set) |
| 31 | `student` | Ivan2 Sercoso2 | `imyeowoim@gmail.com` | Not documented (user-set) |
| 32 | `student` | Tristan Beatriz | `beatriztristan91@gmail.com` | Not documented (user-set) |
| 33 | `student` | Hania Alonto | `haniaalonto01@gmail.com` | Not documented (user-set) |
| 34 | `student` | Ciel Phantomhive | `haniaalonto23@gmail.com` | Not documented (user-set) |
| 35 | `student` | Sofia Aquino | `sofia.aquino@student.demo` | `Student123` |
| 36 | `student` | Rafael Torres | `rafael.torres@student.demo` | `Student123` |
| 37 | `student` | Trisha Lim | `trisha.lim@student.demo` | `Student123` |
| 38 | `student` | Jomer Busbus | `kurtbusbusalt1@gmail.com` | Not documented (user-set) |

*Note: 41 additional `.demo` students in `students.csv` have `user_id = NULL` (no row in `users`). Older seed docs also mention `records@sis.demo` (`Admin123`) and `prof.reyes@sis.demo` (`Staff123`), which are not present in `sis.sqlite`.*

---

## Schema Overview (All 28 Tables)

| Table | Rows | Purpose | Key Columns | Relationships |
| --- | ---: | --- | --- | --- |
| `programs` | 4 | Degree programs (`BSIT`, `BSCS`, `BSIS`, `BSEMC`) | `id` (PK), `code` (UNIQUE), `name` | Referenced by `courses`, `curricula`, `students`, `users`, `enlistment_windows` |
| `users` | 23 | Staff & student login accounts, roles, 2FA & session state | `id` (PK), `email` (UNIQUE), `password_hash`, `role`, `program_id`, `totp_secret`, `session_version` | `program_id -> programs(id)`; referenced by `students`, `sections`, `email_codes`, `password_resets` |
| `curricula` | 5 | Degree study plan headers per program | `id` (PK), `program_id`, `name`, `effective_year` | `program_id -> programs(id)` |
| `courses` | 109 | Subject catalog (GenEd, PE, NSTP, electives, major courses) | `id` (PK), `code` (UNIQUE), `title`, `units`, `program_id` | `program_id -> programs(id)` (`NULL` = shared/GenEd) |
| `course_prerequisites` | 77 | Course prerequisite pairs | `(course_id, prereq_course_id)` (PK) | Both -> `courses(id)` |
| `curriculum_courses` | 167 | Mapping of courses to curriculum year level & semester | `id` (PK), `curriculum_id`, `course_id`, `year_level`, `semester` | `curriculum_id -> curricula(id)`, `course_id -> courses(id)` |
| `terms` | 6 | Academic semesters (4 closed 2024–2026, 1 current, 1 pre-enlistment) | `id` (PK), `school_year`, `semester`, `is_current`, `enrollment_open`, `tuition_per_unit`, `misc_fee`, `closed_at` | Referenced by `sections`, `enlistment_windows`, `registrations`, `payments` |
| `rooms` | 10 | Campus classrooms, labs, AVR, and gymnasium | `id` (PK), `name` (UNIQUE NOCASE), `capacity`, `building` | Matched by name in `sections.room` & `exam_schedules.room` |
| `enlistment_windows` | 4 | Staggered enrollment time slots per term/year/program | `id` (PK), `term_id`, `label`, `year_level`, `program_id`, `opens_at`, `closes_at` | `term_id -> terms(id)`, `program_id -> programs(id)` |
| `students` | 57 | Student master profiles (46 `.demo` + 11 test accounts) | `id` (PK), `student_no` (UNIQUE), `user_id` (UNIQUE), `email`, `program_id`, `year_level`, `status`, `adviser_user_id`, `curriculum_id` | `user_id -> users(id)`, `adviser_user_id -> users(id)`, `program_id -> programs(id)` |
| `sections` | 253 | Class offerings per course & term, with grade-sheet workflow state | `id` (PK), `course_id`, `term_id`, `code`, `instructor`, `instructor_user_id`, `room`, `capacity`, `grades_status` | `course_id -> courses(id)`, `term_id -> terms(id)` |
| `section_meetings` | 438 | Weekly day/time slots for each section (`day`: 1=Mon..7=Sun) | `id` (PK), `section_id`, `day`, `start_time`, `end_time` | `section_id -> sections(id)` |
| `exam_schedules` | 122 | Midterm & final exam schedules for current term sections | `id` (PK), `section_id`, `kind`, `exam_date`, `start_time`, `end_time`, `room` | `section_id -> sections(id)` |
| `enrollments` | 712 | Historical graded enrollments & current/next-term loads | `id` (PK), `student_id`, `section_id`, `status`, `grade`, `enrolled_at` | `student_id -> students(id)`, `section_id -> sections(id)` |
| `waitlist` | 2 | Full-section waitlist queue entries (`IT208` `BSIT-2W`) | `id` (PK), `section_id`, `student_id`, `created_at` | `section_id -> sections(id)`, `student_id -> students(id)` |
| `registrations` | 27 | Term registration workflow (`submitted`, `approved`, `registered`, `returned`) & `cor_no` | `id` (PK), `student_id`, `term_id`, `status`, `cor_no`, `approved_by`, `registered_by` | `student_id -> students(id)`, `term_id -> terms(id)` |
| `payments` | 18 | Cashier payment transactions with Official Receipt (`or_no`) | `id` (PK), `student_id`, `term_id`, `amount`, `or_no` (UNIQUE), `method`, `received_by` | `student_id -> students(id)`, `term_id -> terms(id)` |
| `holds` | 4 | Active student office holds (`Guidance`, `Accounting`, `Library`, `Registrar`) | `id` (PK), `student_id`, `office`, `reason`, `amount`, `created_by`, `cleared_at` | `student_id -> students(id)` |
| `student_documents` | 185 | Admission document records (`psa`, `form138`, `good_moral`, `photo`) | `id` (PK), `student_id`, `doc_type`, `filename`, `stored_name`, `status` | `student_id -> students(id)` |
| `profile_requests` | 6 | Student profile correction requests (`pending` / `approved`) | `id` (PK), `student_id`, `field`, `current_value`, `new_value`, `status` | `student_id -> students(id)` |
| `verifications` | 17 | Public COR verification codes (`verify.php`) | `id` (PK), `code` (UNIQUE), `doc_type`, `student_id`, `term_id`, `summary` | `student_id -> students(id)` |
| `status_history` | 0 | Student status transition log (empty in source DB) | `id` (PK), `student_id`, `old_status`, `new_status`, `changed_at` | `student_id -> students(id)` |
| `login_attempts` | 10 | Failed login attempt rate-limit tracking | `id` (PK), `email`, `ip`, `attempted_at` | — |
| `email_codes` | 51 | Hashed 6-digit email verification codes (`signup` / `login`) | `id` (PK), `user_id`, `purpose`, `code_hash`, `attempts`, `expires_at`, `used_at` | `user_id -> users(id)` (13 historical orphan rows) |
| `password_resets` | 1 | Password reset token hashes | `id` (PK), `user_id`, `token_hash` (UNIQUE), `expires_at`, `used_at` | `user_id -> users(id)` |
| `mail_outbox` | 50 | Logged outbound emails (verification codes, notifications) | `id` (PK), `to_email`, `subject`, `body`, `status`, `created_at` | — |
| `audit_log` | 305 | System & user action audit trail | `id` (PK), `user_id`, `user_name`, `action`, `entity`, `entity_id`, `details`, `ip`, `created_at` | Logical ref to `users(id)` |
| `app_meta` | 2 | Key/value migration & daily-check state (`schema_version`, `inc_check`) | `key` (PK), `value` | — |

---

## Which Tables Other Modules Can Reuse

| Target Module | Primary Tables to Use | How to Plug In |
| --- | --- | --- |
| **Enrollment & Registration** | `students`, `programs`, `terms`, `courses`, `course_prerequisites`, `curricula`, `curriculum_courses`, `sections`, `section_meetings`, `enlistment_windows`, `enrollments`, `waitlist`, `registrations`, `holds`, `student_documents` | Check active `holds` & verified `student_documents`, validate `enlistment_windows`, check `course_prerequisites` & `section_meetings` clashes, insert `enrollments`/`waitlist`, update `registrations`. |
| **Grading, Standing & Transcript** | `students`, `programs`, `terms`, `courses`, `curricula`, `curriculum_courses`, `sections`, `enrollments`, `verifications` | Read/write `enrollments.grade` (`1.00`–`5.00`, `INC`, `DRP`) and `sections.grades_status`; compute GWA, Dean's List, Probation, and checklist completion against `curriculum_courses`. |
| **Scheduling, Rooms & Exams** | `terms`, `courses`, `rooms`, `sections`, `section_meetings`, `exam_schedules`, `users` | Schedule `section_meetings` and `exam_schedules` using `rooms.capacity` and `sections.instructor_user_id` without room, instructor, or student clashes. |
| **Payments / Cashier / Accounting** | `students`, `terms`, `enrollments`, `sections`, `courses`, `registrations`, `payments`, `holds` | Compute fee assessment from enrolled course units × `terms.tuition_per_unit` + `terms.misc_fee`, record `payments` with unique `or_no`, and place/clear `Accounting` rows in `holds`. |
| **Library Module** | `students`, `users`, `programs`, `terms`, `holds` | Identify borrowers via `students.student_no` / `users.email`; place or clear `office = 'Library'` clearance holds in `holds` (demo includes a Library hold on `student_id=51`). |
| **Clinic / Health Services** | `students`, `users`, `programs`, `terms`, `student_documents`, `holds` | Link medical/health records to `students.id` (`student_no`, `birthdate`, `phone`, `program_id`, `year_level`); optionally store medical files or place `Clinic` holds in `holds`. |
| **Advising & Student Portal** | `students`, `users`, `curricula`, `curriculum_courses`, `enrollments`, `holds`, `profile_requests`, `student_documents`, `verifications` | Filter advisees by `students.adviser_user_id`, review `registrations` & `profile_requests`, and verify COR/TOR codes via `verifications.code`. |
