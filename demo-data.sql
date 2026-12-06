-- Student Information System (SIS) - Full Database Export (All 28 Tables & All Rows)
-- Generated from a read-only copy of web/database/sis.sqlite.
-- Uses PRAGMA foreign_keys=OFF during import (standard sqlite3 .dump convention) because
-- 13 historical rows in email_codes reference deleted user IDs (18,22,23,24,25,27,28).

PRAGMA foreign_keys = OFF;
BEGIN TRANSACTION;

-- Table: app_meta (2 rows)
CREATE TABLE app_meta (key TEXT PRIMARY KEY, value TEXT);
INSERT INTO "app_meta" ("key", "value") VALUES ('inc_check', '2026-12-02');
INSERT INTO "app_meta" ("key", "value") VALUES ('schema_version', '4');

-- Table: programs (4 rows)
CREATE TABLE programs (
  id   INTEGER PRIMARY KEY AUTOINCREMENT,
  code TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL
);
INSERT INTO "programs" ("id", "code", "name") VALUES (1, 'BSIT', 'Bachelor of Science in Information Technology');
INSERT INTO "programs" ("id", "code", "name") VALUES (2, 'BSCS', 'Bachelor of Science in Computer Science');
INSERT INTO "programs" ("id", "code", "name") VALUES (3, 'BSIS', 'Bachelor of Science in Information Systems');
INSERT INTO "programs" ("id", "code", "name") VALUES (4, 'BSEMC', 'Bachelor of Science in Entertainment and Multimedia Computing');

-- Table: users (23 rows)
CREATE TABLE "users" (
            id                   INTEGER PRIMARY KEY AUTOINCREMENT,
            name                 TEXT    NOT NULL,
            email                TEXT    NOT NULL UNIQUE,
            password_hash        TEXT    NOT NULL,
            role                 TEXT    NOT NULL DEFAULT 'student' CHECK (role IN ('super_admin','admin','chair','instructor','cashier','student')),
            is_active            INTEGER NOT NULL DEFAULT 1,
            must_change_password INTEGER NOT NULL DEFAULT 0,
            last_login_at        TEXT    NULL,
            created_at           TEXT    NOT NULL DEFAULT (datetime('now','localtime')),
            program_id           INTEGER NULL REFERENCES programs(id) ON DELETE SET NULL,
            totp_secret          TEXT    NULL,
            totp_enabled         INTEGER NOT NULL DEFAULT 0,
            session_version      INTEGER NOT NULL DEFAULT 1,
            privacy_accepted_at  TEXT    NULL
        , email_verified_at TEXT NULL);
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (1, 'Super Admin', 'superadmin@sis.local', '$2y$10$UaCxzykOQI7f08nOWEyrveSMOQQ8gc1qVPqzALx1MuBbJFLSeuGre', 'super_admin', 1, 0, '2026-11-27 19:52:13', '2026-11-27 18:13:24', NULL, NULL, 0, 1, NULL, NULL);
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (2, 'kurt busbus', 'kurtbusbus@gmail.com', '$2y$10$3sZ0IJafFuZqedkTpb0yNeSx1qa4ewxdAxdIsQz7oaynDRPIiWbPq', 'student', 1, 0, '2026-11-29 16:01:52', '2026-11-27 18:22:23', NULL, NULL, 0, 1, '2026-11-29 11:53:34', '2026-11-27 19:35:46');
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (3, 'kurt busbuss', 'kurtbusbus1@gmail.com', '$2y$10$kfMB4etD/BG06n2hg03YpuN/BMBWW6he0y4Et0UppLNQxQMbkdTuC', 'admin', 1, 0, '2026-11-29 14:15:37', '2026-11-27 18:23:38', NULL, 'R5TFA6W52TOACQ6IIWHYQKWDHFRYBJV6', 1, 1, '2026-11-28 17:25:32', NULL);
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (4, 'jomer busbus', 'jomerbusbus@gmail.com', '$2y$10$4W82/vzgNRV9Ec96jsR32ux44TunuodYWxpDtLDiK4Musq3IK1QTi', 'student', 1, 0, NULL, '2026-11-27 19:32:19', NULL, NULL, 0, 1, NULL, '2026-11-27 19:32:19');
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (5, 'Maria Santos', 'maria.santos@student.demo', '$2y$10$HrcBYrlHgWh6lpnRmXoaLurPCepASfsSfNfA8jzx79ZuEEnPbVrdO', 'student', 1, 0, '2026-11-29 17:28:12', '2026-11-27 19:57:38', NULL, NULL, 0, 1, '2026-11-28 17:34:57', '2026-11-29 10:45:17');
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (7, 'Paolo Garcia', 'paolo.garcia@student.demo', '$2y$10$Vv4PjAV/ntrVKcW3CDQReOnU.AOGzIHSLp8rznm6AI5mZBhewETNG', 'student', 1, 0, '2026-11-29 17:00:07', '2026-11-27 19:57:38', NULL, NULL, 0, 1, '2026-11-29 16:10:47', '2026-11-27 21:11:10');
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (11, 'Rosa Lopez', 'superadmin.demo@sis.demo', '$2y$10$PnhImpEQnJlnJV/htALXueMXcRqleVNf1d8dWIpxuohaoDwW9XNmW', 'super_admin', 1, 0, '2026-12-03 11:33:19', '2026-11-27 20:13:24', NULL, 'SZU6FV5PQIJDBHLNQVPE4K5PIRVFWAWS', 1, 4, '2026-11-28 17:25:45', NULL);
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (12, 'Ana Cruz', 'registrar@sis.demo', '$2y$10$qh5XyMIGNINC1SQBv.B5/ufBvOE9hDjCVYBcLQqa./rMc8LvcLupG', 'admin', 1, 0, '2026-12-01 10:15:48', '2026-11-27 20:13:24', NULL, 'YU65CYUOGPWVNSXBBQTRHFZOUTOBL2MR', 1, 1, '2026-11-29 14:18:00', NULL);
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (14, 'Prof. Cruz', 'prof.cruz@sis.demo', '$2y$10$l0lrpHHp0blVzoi6ogSqquI8GEmzyZwX08yV5Cmlo0AnsZo2UZbz6', 'instructor', 1, 0, '2026-11-29 17:00:07', '2026-11-28 17:25:17', NULL, 'JBSWY3DPEHPK3PXP', 1, 1, '2026-11-29 16:10:47', NULL);
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (16, 'Dr. Villanueva', 'chair.bsit@sis.demo', '$2y$10$l0lrpHHp0blVzoi6ogSqquI8GEmzyZwX08yV5Cmlo0AnsZo2UZbz6', 'chair', 1, 0, '2026-11-29 17:00:06', '2026-11-28 17:25:17', 1, 'JBSWY3DPEHPK3PXP', 1, 1, '2026-11-29 16:10:47', NULL);
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (17, 'Lorna Dizon', 'cashier@sis.demo', '$2y$10$l0lrpHHp0blVzoi6ogSqquI8GEmzyZwX08yV5Cmlo0AnsZo2UZbz6', 'cashier', 1, 0, '2026-11-29 17:00:07', '2026-11-28 17:25:17', NULL, 'JBSWY3DPEHPK3PXP', 1, 1, '2026-11-29 16:10:47', NULL);
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (19, 'Jake Hanma', 'hackerim871@gmail.com', '$2y$10$1Pk4YR0dPDhA7pKB2h1PZuOYoqINfoZg/f41qbn5zdUD.fHkaZvKi', 'student', 1, 0, NULL, '2026-11-29 11:09:08', NULL, NULL, 0, 1, NULL, NULL);
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (26, 'Test Mailer', 'kurtbusbus1+sis@gmail.com', '$2y$10$GUZrnhE9pLqrlmmRV8Qkou149zjX7xojb/XioBr.m0BLu4iPXewye', 'student', 1, 0, NULL, '2026-11-29 11:51:54', NULL, NULL, 0, 1, NULL, NULL);
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (29, 'Public Test', 'kurtbusbus1+pub@gmail.com', '$2y$10$6Zt6zNd5iSoYssicWW/eSeftj1cOOPc/wDSzt/d5ftq49xBxH1tIG', 'student', 1, 0, NULL, '2026-11-29 12:08:57', NULL, NULL, 0, 1, NULL, NULL);
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (30, 'IvanRey Sercoso', 'sercosoivanrey@gmail.com', '$2y$10$tdtLCmVLTlsASl1saCF8.OZbU5bJAefZftlhktTeVdGYpAvM0cdVG', 'student', 1, 0, '2026-11-29 15:17:11', '2026-11-29 13:35:24', NULL, NULL, 0, 1, '2026-11-29 13:35:56', '2026-11-29 13:35:49');
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (31, 'Ivan2 Sercoso2', 'imyeowoim@gmail.com', '$2y$10$VsBqy6xKm3O/ENZDFnssB.98VJs5tSbWLeIFXwFTYnDIAkEgXyEAm', 'student', 1, 0, '2026-11-29 14:02:35', '2026-11-29 14:01:56', NULL, NULL, 0, 1, '2026-11-29 14:02:37', '2026-11-29 14:02:35');
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (32, 'Tristan Beatriz', 'beatriztristan91@gmail.com', '$2y$10$IYqLGJMJN4OkNoaEMcGswuW8BcortF4WHwMnPli/VbVlFQtjc0Fhi', 'student', 1, 0, '2026-11-29 15:18:04', '2026-11-29 15:17:38', NULL, NULL, 0, 1, '2026-11-29 15:18:15', '2026-11-29 15:18:04');
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (33, 'Hania Alonto', 'haniaalonto01@gmail.com', '$2y$10$ezL8MwymkWujAZzX5XXzXOjkbF9WrIkrSOqqY36dpmxWWwbyecG4y', 'student', 1, 0, NULL, '2026-11-29 15:18:12', NULL, NULL, 0, 1, NULL, NULL);
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (34, 'Ciel Phantomhive', 'haniaalonto23@gmail.com', '$2y$10$epKDIFLKTd/gR4VUJsm/SOASOD7p/qNVcCHxMay4w/QRvjktUQf4W', 'student', 1, 0, '2026-12-01 12:02:40', '2026-11-29 15:28:24', NULL, NULL, 0, 1, '2026-11-29 15:28:56', '2026-11-29 15:28:51');
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (35, 'Sofia Aquino', 'sofia.aquino@student.demo', '$2y$10$nXZRN67qaRn7cQD8iTKzYuPLeY0SvGgUAAaXqsLeSxtAcrKjjgj9K', 'student', 1, 0, '2026-11-29 17:00:08', '2026-11-29 16:10:48', NULL, NULL, 0, 1, '2026-11-29 16:10:47', '2026-11-29 16:10:47');
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (36, 'Rafael Torres', 'rafael.torres@student.demo', '$2y$10$nXZRN67qaRn7cQD8iTKzYuPLeY0SvGgUAAaXqsLeSxtAcrKjjgj9K', 'student', 1, 0, '2026-11-29 17:00:08', '2026-11-29 16:10:48', NULL, NULL, 0, 1, '2026-11-29 16:10:47', '2026-11-29 16:10:47');
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (37, 'Trisha Lim', 'trisha.lim@student.demo', '$2y$10$nXZRN67qaRn7cQD8iTKzYuPLeY0SvGgUAAaXqsLeSxtAcrKjjgj9K', 'student', 1, 0, '2026-11-29 17:28:11', '2026-11-29 16:10:48', NULL, NULL, 0, 1, '2026-11-29 16:10:47', '2026-11-29 16:10:47');
INSERT INTO "users" ("id", "name", "email", "password_hash", "role", "is_active", "must_change_password", "last_login_at", "created_at", "program_id", "totp_secret", "totp_enabled", "session_version", "privacy_accepted_at", "email_verified_at") VALUES (38, 'Jomer Busbus', 'kurtbusbusalt1@gmail.com', '$2y$10$jLbCij.8WxtREy4IUvuIfOwdQ.YaWtjr70J80ONKnKaLyhzsS.Lju', 'student', 1, 0, '2026-12-02 11:25:44', '2026-12-02 11:25:05', NULL, NULL, 0, 1, '2026-12-02 11:26:21', '2026-12-02 11:25:44');

-- Table: curricula (5 rows)
CREATE TABLE curricula (
        id INTEGER PRIMARY KEY AUTOINCREMENT, program_id INTEGER NOT NULL REFERENCES programs(id) ON DELETE CASCADE,
        name TEXT NOT NULL, effective_year INTEGER NOT NULL, UNIQUE (program_id, name));
INSERT INTO "curricula" ("id", "program_id", "name", "effective_year") VALUES (1, 1, 'BSIT 2024', 2024);
INSERT INTO "curricula" ("id", "program_id", "name", "effective_year") VALUES (2, 2, 'BSCS', 2026);
INSERT INTO "curricula" ("id", "program_id", "name", "effective_year") VALUES (3, 3, 'BSIS 2025', 2025);
INSERT INTO "curricula" ("id", "program_id", "name", "effective_year") VALUES (4, 4, 'BSEMC 2025', 2025);
INSERT INTO "curricula" ("id", "program_id", "name", "effective_year") VALUES (5, 2, 'BSCS 2027', 2026);

-- Table: courses (109 rows)
CREATE TABLE courses (
  id          INTEGER PRIMARY KEY AUTOINCREMENT,
  code        TEXT    NOT NULL UNIQUE,
  title       TEXT    NOT NULL,
  units       REAL    NOT NULL DEFAULT 3.0,
  description TEXT    NULL,
  program_id  INTEGER NULL REFERENCES programs(id) ON DELETE SET NULL
);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (1, 'IT101', 'Introduction to Computing', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (2, 'GE101', 'Purposive Communication', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (3, 'GE102', 'Mathematics in the Modern World', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (4, 'GE103', 'Understanding the Self', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (5, 'PE101', 'Physical Fitness and Wellness', 2.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (6, 'NSTP1', 'National Service Training Program 1', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (7, 'IT102', 'Computer Programming 1', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (8, 'IT201', 'Computer Programming 2', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (9, 'IT202', 'Data Structures and Algorithms', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (10, 'IT203', 'Database Management Systems', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (11, 'IT204', 'Web Systems and Technologies', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (12, 'IT205', 'Networking 1', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (13, 'CS101', 'Discrete Structures', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (14, 'CS102', 'Design and Analysis of Algorithms', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (15, 'IS101', 'Fundamentals of Information Systems', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (16, 'EMC101', 'Introduction to Multimedia', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (17, 'CS201', 'Object-Oriented Programming', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (18, 'IS201', 'Enterprise Architecture', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (19, 'EMC201', '2D Digital Animation', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (20, 'GE104', 'Readings in Philippine History', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (21, 'GE105', 'Ethics', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (22, 'GE106', 'Science, Technology, and Society', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (23, 'GE107', 'The Contemporary World', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (24, 'GE108', 'Art Appreciation', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (25, 'GE109', 'Living in the IT Era', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (26, 'GE201', 'Technopreneurship and Innovation', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (27, 'GE301', 'Quantitative Methods in Computing', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (28, 'CS_ELEC1', 'Cloud and DevOps Essentials', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (29, 'CS_ELEC2', 'Special Topics in Computing', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (30, 'PE102', 'Rhythmic Activities and Sports', 2.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (31, 'PE201', 'Dual Sports and Recreation', 2.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (32, 'PE202', 'Team Sports and Fitness', 2.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (33, 'NSTP2', 'National Service Training Program 2', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (34, 'IT103', 'Discrete Mathematics for IT', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (35, 'IT206', 'Networking 2', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (36, 'IT207', 'Information Assurance and Security 1', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (37, 'IT208', 'Human Computer Interaction', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (38, 'IT301', 'Systems Integration and Architecture', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (39, 'IT302', 'Platform Technologies', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (40, 'IT303', 'Mobile Application Development', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (41, 'IT304', 'Systems Administration and Maintenance', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (42, 'IT305', 'Integrative Programming and Technologies', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (43, 'IT306', 'IT Research Methods', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (44, 'IT401', 'IT Capstone Project 1', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (45, 'IT402', 'IT Practicum / Internship', 6.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (46, 'IT403', 'Social and Professional Issues in IT', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (47, 'IT404', 'Advanced Database Systems', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (48, 'IT405', 'Cloud Computing Architecture', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (49, 'IT406', 'IT Capstone Project 2', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (50, 'IT407', 'Emerging Trends in IT', 3.0, NULL, 1);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (51, 'CS103', 'Fundamentals of Programming', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (52, 'CS104', 'Intermediate Programming', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (53, 'CS202', 'Operating Systems', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (54, 'CS203', 'Computer Architecture and Organization', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (55, 'CS204', 'Data Structures for Computer Science', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (56, 'CS205', 'Information Management', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (57, 'CS206', 'Programming Languages', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (58, 'CS301', 'Software Engineering', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (59, 'CS302', 'Automata Theory and Formal Languages', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (60, 'CS303', 'Artificial Intelligence', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (61, 'CS304', 'Computer Networks', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (62, 'CS305', 'Compiler Construction', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (63, 'CS306', 'Parallel and Distributed Computing', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (64, 'CS307', 'CS Research Methods', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (65, 'CS401', 'CS Thesis Writing 1', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (66, 'CS402', 'Machine Learning Fundamentals', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (67, 'CS403', 'Information Security', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (68, 'CS404', 'Graphics and Visual Computing', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (69, 'CS405', 'CS Thesis Writing 2', 3.0, NULL, 2);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (70, 'IS102', 'Organization and Management Concepts', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (71, 'IS103', 'Computer Programming for IS', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (72, 'IS202', 'Business Process Management', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (73, 'IS203', 'Database Design for Business', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (74, 'IS204', 'Financial Management Systems', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (75, 'IS205', 'IS Strategy and Governance', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (76, 'IS206', 'Systems Analysis and Design', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (77, 'IS301', 'IS Project Management', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (78, 'IS302', 'IT Infrastructure and Network Ops', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (79, 'IS303', 'Business Intelligence and Analytics', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (80, 'IS304', 'Enterprise Resource Planning', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (81, 'IS305', 'E-Commerce Systems', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (82, 'IS306', 'IS Research Methods', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (83, 'IS401', 'IS Capstone Project 1', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (84, 'IS402', 'IT Audit and Controls', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (85, 'IS403', 'Knowledge Management Systems', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (86, 'IS404', 'IS Practicum / Internship', 6.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (87, 'IS405', 'IS Capstone Project 2', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (88, 'IS406', 'IT Service Management', 3.0, NULL, 3);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (89, 'EMC102', 'Drawing and Perspective', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (90, 'EMC103', 'Scripting for Interactive Media', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (91, 'EMC202', '3D Modeling and Texturing', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (92, 'EMC203', 'Usability and Game Mechanics', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (93, 'EMC204', '3D Animation and Rigging', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (94, 'EMC205', 'Sound and Motion Graphics', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (95, 'EMC206', 'Web Design and Storytelling', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (96, 'EMC301', 'Game Design and Prototyping', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (97, 'EMC302', 'Audio-Visual Production', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (98, 'EMC303', 'Texture and Shader Design', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (99, 'EMC304', 'Storyboarding and Scriptwriting', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (100, 'EMC305', 'Artificial Intelligence in Games', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (101, 'EMC306', 'EMC Research Methods', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (102, 'EMC401', 'EMC Capstone Project 1', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (103, 'EMC402', 'Game Engine Development', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (104, 'EMC403', 'Portfolio and Studio Management', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (105, 'EMC404', 'EMC Practicum / Internship', 6.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (106, 'EMC405', 'EMC Capstone Project 2', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (107, 'EMC406', 'Interactive Exhibit Design', 3.0, NULL, 4);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (108, 'GE202', 'Cyberlaw, Data Privacy, and Ethics', 3.0, NULL, NULL);
INSERT INTO "courses" ("id", "code", "title", "units", "description", "program_id") VALUES (109, 'CS406', 'CS Practicum / Internship', 6.0, NULL, 2);

-- Table: course_prerequisites (77 rows)
CREATE TABLE course_prerequisites (
  course_id        INTEGER NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
  prereq_course_id INTEGER NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
  PRIMARY KEY (course_id, prereq_course_id)
);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (8, 7);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (9, 8);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (10, 7);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (11, 7);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (12, 1);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (14, 13);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (17, 13);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (18, 15);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (19, 16);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (30, 5);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (31, 30);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (32, 31);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (33, 6);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (35, 12);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (36, 12);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (37, 1);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (38, 10);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (39, 8);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (40, 11);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (41, 12);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (42, 9);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (43, 10);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (44, 38);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (45, 44);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (47, 10);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (48, 41);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (49, 44);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (52, 51);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (53, 51);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (54, 13);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (55, 17);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (56, 51);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (57, 17);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (58, 14);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (59, 14);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (60, 14);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (61, 53);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (62, 59);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (63, 53);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (64, 14);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (65, 58);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (66, 14);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (67, 61);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (69, 65);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (71, 15);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (72, 15);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (73, 71);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (75, 18);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (76, 72);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (77, 18);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (78, 15);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (79, 73);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (80, 72);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (81, 71);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (82, 73);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (83, 77);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (84, 75);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (85, 18);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (86, 83);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (87, 83);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (90, 16);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (91, 16);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (92, 90);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (93, 91);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (94, 16);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (95, 90);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (96, 19);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (97, 16);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (98, 91);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (99, 89);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (100, 92);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (102, 96);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (103, 96);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (104, 97);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (105, 102);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (106, 102);
INSERT INTO "course_prerequisites" ("course_id", "prereq_course_id") VALUES (109, 65);

-- Table: curriculum_courses (167 rows)
CREATE TABLE curriculum_courses (
        id INTEGER PRIMARY KEY AUTOINCREMENT, curriculum_id INTEGER NOT NULL REFERENCES curricula(id) ON DELETE CASCADE,
        course_id INTEGER NOT NULL REFERENCES courses(id) ON DELETE CASCADE, year_level INTEGER NOT NULL,
        semester TEXT NOT NULL CHECK (semester IN ('1st','2nd','Summer')), UNIQUE (curriculum_id, course_id));
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1550, 1, 2, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1551, 1, 3, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1552, 1, 1, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1553, 1, 7, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1554, 1, 5, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1555, 1, 6, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1556, 1, 4, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1557, 1, 20, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1558, 1, 21, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1559, 1, 34, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1560, 1, 30, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1561, 1, 33, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1562, 1, 22, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1563, 1, 8, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1564, 1, 10, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1565, 1, 11, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1566, 1, 12, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1567, 1, 31, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1568, 1, 23, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1569, 1, 24, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1570, 1, 25, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1571, 1, 9, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1572, 1, 35, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1573, 1, 37, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1574, 1, 32, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1575, 1, 27, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1576, 1, 36, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1577, 1, 38, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1578, 1, 39, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1579, 1, 40, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1580, 1, 26, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1581, 1, 41, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1582, 1, 42, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1583, 1, 43, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1584, 1, 50, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1585, 1, 28, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1586, 1, 44, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1587, 1, 46, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1588, 1, 47, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1589, 1, 48, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1590, 1, 29, 4, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1591, 1, 45, 4, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1592, 1, 49, 4, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1593, 2, 3, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1594, 2, 4, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1595, 2, 13, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1596, 2, 51, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1597, 2, 5, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1598, 2, 6, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1599, 2, 2, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1600, 2, 20, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1601, 2, 21, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1602, 2, 52, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1603, 2, 30, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1604, 2, 33, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1605, 2, 22, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1606, 2, 14, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1607, 2, 17, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1608, 2, 53, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1609, 2, 54, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1610, 2, 31, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1611, 2, 23, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1612, 2, 24, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1613, 2, 25, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1614, 2, 55, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1615, 2, 56, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1616, 2, 57, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1617, 2, 32, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1618, 2, 27, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1619, 2, 58, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1620, 2, 59, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1621, 2, 60, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1622, 2, 61, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1623, 2, 26, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1624, 2, 62, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1625, 2, 63, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1626, 2, 64, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1627, 2, 29, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1628, 2, 28, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1629, 2, 65, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1630, 2, 66, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1631, 2, 67, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1632, 2, 68, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1633, 2, 69, 4, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1634, 2, 109, 4, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1635, 3, 3, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1636, 3, 4, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1637, 3, 15, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1638, 3, 70, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1639, 3, 5, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1640, 3, 6, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1641, 3, 2, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1642, 3, 20, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1643, 3, 21, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1644, 3, 71, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1645, 3, 30, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1646, 3, 33, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1647, 3, 22, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1648, 3, 23, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1649, 3, 18, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1650, 3, 72, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1651, 3, 73, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1652, 3, 31, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1653, 3, 24, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1654, 3, 25, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1655, 3, 74, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1656, 3, 75, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1657, 3, 76, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1658, 3, 32, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1659, 3, 27, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1660, 3, 77, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1661, 3, 78, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1662, 3, 79, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1663, 3, 80, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1664, 3, 108, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1665, 3, 81, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1666, 3, 82, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1667, 3, 88, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1668, 3, 29, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1669, 3, 28, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1670, 3, 26, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1671, 3, 83, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1672, 3, 84, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1673, 3, 85, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1674, 3, 86, 4, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1675, 3, 87, 4, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1676, 4, 3, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1677, 4, 4, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1678, 4, 16, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1679, 4, 89, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1680, 4, 5, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1681, 4, 6, 1, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1682, 4, 2, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1683, 4, 20, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1684, 4, 21, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1685, 4, 90, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1686, 4, 30, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1687, 4, 33, 1, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1688, 4, 22, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1689, 4, 23, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1690, 4, 19, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1691, 4, 91, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1692, 4, 92, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1693, 4, 31, 2, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1694, 4, 24, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1695, 4, 25, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1696, 4, 93, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1697, 4, 94, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1698, 4, 95, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1699, 4, 32, 2, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1700, 4, 27, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1701, 4, 96, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1702, 4, 97, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1703, 4, 98, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1704, 4, 99, 3, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1705, 4, 108, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1706, 4, 100, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1707, 4, 101, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1708, 4, 107, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1709, 4, 29, 3, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1710, 4, 28, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1711, 4, 26, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1712, 4, 102, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1713, 4, 103, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1714, 4, 104, 4, '1st');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1715, 4, 105, 4, '2nd');
INSERT INTO "curriculum_courses" ("id", "curriculum_id", "course_id", "year_level", "semester") VALUES (1716, 4, 106, 4, '2nd');

-- Table: terms (6 rows)
CREATE TABLE terms (
  id              INTEGER PRIMARY KEY AUTOINCREMENT,
  school_year     TEXT    NOT NULL,                 -- e.g. 2026-2027
  semester        TEXT    NOT NULL CHECK (semester IN ('1st','2nd','Summer')),
  start_date      TEXT    NOT NULL,
  end_date        TEXT    NOT NULL,
  is_current      INTEGER NOT NULL DEFAULT 0,
  enrollment_open INTEGER NOT NULL DEFAULT 0,
  max_units       REAL    NOT NULL DEFAULT 26.0, add_drop_deadline TEXT NULL, grade_deadline TEXT NULL, inc_months INTEGER NOT NULL DEFAULT 12, schedule_published INTEGER NOT NULL DEFAULT 1, overload_units REAL NOT NULL DEFAULT 3, tuition_per_unit REAL NOT NULL DEFAULT 0, misc_fee REAL NOT NULL DEFAULT 0, closed_at TEXT NULL,
  UNIQUE (school_year, semester)
);
INSERT INTO "terms" ("id", "school_year", "semester", "start_date", "end_date", "is_current", "enrollment_open", "max_units", "add_drop_deadline", "grade_deadline", "inc_months", "schedule_published", "overload_units", "tuition_per_unit", "misc_fee", "closed_at") VALUES (1, '2026-2027', '1st', '2026-08-17', '2026-12-18', 1, 0, 26.0, '2026-08-31', '2026-12-23', 12, 1, 3.0, 650.0, 2500.0, NULL);
INSERT INTO "terms" ("id", "school_year", "semester", "start_date", "end_date", "is_current", "enrollment_open", "max_units", "add_drop_deadline", "grade_deadline", "inc_months", "schedule_published", "overload_units", "tuition_per_unit", "misc_fee", "closed_at") VALUES (3, '2025-2026', '2nd', '2026-01-12', '2026-05-30', 0, 0, 26.0, '2026-01-26', '2026-06-10', 12, 1, 3.0, 650.0, 2500.0, '2026-06-15 17:00:00');
INSERT INTO "terms" ("id", "school_year", "semester", "start_date", "end_date", "is_current", "enrollment_open", "max_units", "add_drop_deadline", "grade_deadline", "inc_months", "schedule_published", "overload_units", "tuition_per_unit", "misc_fee", "closed_at") VALUES (4, '2026-2027', '2nd', '2027-01-18', '2027-05-28', 0, 1, 26.0, '2027-02-01', '2027-06-05', 12, 1, 3.0, 650.0, 2500.0, NULL);
INSERT INTO "terms" ("id", "school_year", "semester", "start_date", "end_date", "is_current", "enrollment_open", "max_units", "add_drop_deadline", "grade_deadline", "inc_months", "schedule_published", "overload_units", "tuition_per_unit", "misc_fee", "closed_at") VALUES (5, '2024-2025', '1st', '2024-08-12', '2024-12-20', 0, 0, 26.0, '2024-08-26', '2024-12-23', 12, 1, 3.0, 650.0, 2500.0, '2025-01-06 17:00:00');
INSERT INTO "terms" ("id", "school_year", "semester", "start_date", "end_date", "is_current", "enrollment_open", "max_units", "add_drop_deadline", "grade_deadline", "inc_months", "schedule_published", "overload_units", "tuition_per_unit", "misc_fee", "closed_at") VALUES (6, '2024-2025', '2nd', '2025-01-13', '2025-05-30', 0, 0, 26.0, '2025-01-27', '2025-06-10', 12, 1, 3.0, 650.0, 2500.0, '2025-06-16 17:00:00');
INSERT INTO "terms" ("id", "school_year", "semester", "start_date", "end_date", "is_current", "enrollment_open", "max_units", "add_drop_deadline", "grade_deadline", "inc_months", "schedule_published", "overload_units", "tuition_per_unit", "misc_fee", "closed_at") VALUES (7, '2025-2026', '1st', '2025-08-11', '2025-12-19', 0, 0, 26.0, '2025-08-25', '2025-12-23', 12, 1, 3.0, 650.0, 2500.0, '2026-01-05 17:00:00');

-- Table: rooms (10 rows)
CREATE TABLE rooms (
        id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL UNIQUE COLLATE NOCASE, capacity INTEGER NOT NULL, building TEXT NULL);
INSERT INTO "rooms" ("id", "name", "capacity", "building") VALUES (1, 'AVR', 60, NULL);
INSERT INTO "rooms" ("id", "name", "capacity", "building") VALUES (2, 'Gymnasium', 50, NULL);
INSERT INTO "rooms" ("id", "name", "capacity", "building") VALUES (3, 'Lab 1', 40, NULL);
INSERT INTO "rooms" ("id", "name", "capacity", "building") VALUES (4, 'Lab 2', 40, NULL);
INSERT INTO "rooms" ("id", "name", "capacity", "building") VALUES (5, 'Lab 3', 40, NULL);
INSERT INTO "rooms" ("id", "name", "capacity", "building") VALUES (6, 'Lab 4', 40, NULL);
INSERT INTO "rooms" ("id", "name", "capacity", "building") VALUES (7, 'Room 201', 45, NULL);
INSERT INTO "rooms" ("id", "name", "capacity", "building") VALUES (8, 'Room 202', 45, NULL);
INSERT INTO "rooms" ("id", "name", "capacity", "building") VALUES (9, 'Room 203', 40, NULL);
INSERT INTO "rooms" ("id", "name", "capacity", "building") VALUES (10, 'Room 204', 40, NULL);

-- Table: enlistment_windows (4 rows)
CREATE TABLE enlistment_windows (
        id INTEGER PRIMARY KEY AUTOINCREMENT, term_id INTEGER NOT NULL REFERENCES terms(id) ON DELETE CASCADE,
        label TEXT NOT NULL, year_level INTEGER NULL, program_id INTEGER NULL REFERENCES programs(id) ON DELETE CASCADE,
        opens_at TEXT NOT NULL, closes_at TEXT NOT NULL);
INSERT INTO "enlistment_windows" ("id", "term_id", "label", "year_level", "program_id", "opens_at", "closes_at") VALUES (1, 4, 'Early enlistment — Year 2', 2, NULL, '2026-11-28 08:00:00', '2026-12-15 20:00:00');
INSERT INTO "enlistment_windows" ("id", "term_id", "label", "year_level", "program_id", "opens_at", "closes_at") VALUES (2, 4, 'Early enlistment — Year 1', 1, NULL, '2026-11-28 08:00:00', '2026-12-15 20:00:00');
INSERT INTO "enlistment_windows" ("id", "term_id", "label", "year_level", "program_id", "opens_at", "closes_at") VALUES (3, 4, 'Seniors priority (Year 4)', 4, NULL, '2027-01-04 08:00:00', '2027-01-06 20:00:00');
INSERT INTO "enlistment_windows" ("id", "term_id", "label", "year_level", "program_id", "opens_at", "closes_at") VALUES (4, 4, 'Juniors priority (Year 3)', 3, NULL, '2027-01-07 08:00:00', '2027-01-09 20:00:00');

-- Table: students (57 rows)
CREATE TABLE "students" (
            id              INTEGER PRIMARY KEY AUTOINCREMENT,
            user_id         INTEGER NULL UNIQUE REFERENCES users(id) ON DELETE SET NULL,
            student_no      TEXT    NOT NULL UNIQUE,
            first_name      TEXT    NOT NULL,
            last_name       TEXT    NOT NULL,
            email           TEXT    NOT NULL,
            phone           TEXT    NULL,
            birthdate       TEXT    NULL,
            address         TEXT    NULL,
            program_id      INTEGER NULL REFERENCES programs(id) ON DELETE SET NULL,
            year_level      INTEGER NOT NULL DEFAULT 1,
            status          TEXT    NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive','loa','shifted','graduated','dropped')),
            created_at      TEXT    NOT NULL DEFAULT (datetime('now','localtime')),
            adviser_user_id INTEGER NULL REFERENCES users(id) ON DELETE SET NULL,
            curriculum_id   INTEGER NULL,
            is_graduating   INTEGER NOT NULL DEFAULT 0
        );
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (1, 2, '2026-00001', 'kurt', 'busbus', 'kurtbusbus@gmail.com', NULL, NULL, NULL, NULL, 1, 'active', '2026-11-27 18:22:23', NULL, NULL, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (2, 4, '2026-00002', 'jomer', 'busbus', 'jomerbusbus@gmail.com', NULL, NULL, NULL, 1, 1, 'active', '2026-11-27 19:32:19', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (3, 5, '2026-00003', 'Maria', 'Santos', 'maria.santos@student.demo', '09174979009', '2006-01-01', '12 Mabini St., Quezon City', 1, 2, 'active', '2026-11-27 19:57:38', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (4, NULL, '2026-00004', 'John', 'Dela Cruz', 'john.delacruz@student.demo', '09998260493', '2006-02-02', '13 Mabini St., Quezon City', 1, 2, 'active', '2026-11-27 19:57:38', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (5, NULL, '2026-00005', 'Aira', 'Reyes', 'aira.reyes@student.demo', '09656093221', '2006-03-03', '14 Mabini St., Quezon City', 1, 2, 'active', '2026-11-27 19:57:38', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (6, 7, '2026-00006', 'Paolo', 'Garcia', 'paolo.garcia@student.demo', '09424087520', '2006-04-04', '15 Mabini St., Quezon City', 2, 2, 'active', '2026-11-27 19:57:38', 14, 2, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (7, NULL, '2026-00007', 'Kim', 'Navarro', 'kim.navarro@student.demo', '09335145696', '2007-05-05', '16 Mabini St., Quezon City', 4, 1, 'active', '2026-11-27 19:57:38', 14, 4, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (8, NULL, '2026-00008', 'Lea', 'Mendoza', 'lea.mendoza@student.demo', '09471076844', '2007-06-06', '17 Mabini St., Quezon City', 1, 1, 'active', '2026-11-27 19:57:38', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (9, NULL, '2026-00009', 'Carlo', 'Bautista', 'carlo.bautista@student.demo', '09495158053', '2007-07-07', '18 Mabini St., Quezon City', 1, 1, 'active', '2026-11-27 19:57:38', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (10, NULL, '2026-00010', 'Andrea', 'Villanueva', 'andrea.villanueva@student.demo', '09184136069', '2007-08-08', '19 Mabini St., Quezon City', 3, 1, 'active', '2026-11-27 19:57:38', 14, 3, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (11, NULL, '2026-00011', 'Miguel', 'Ramos', 'miguel.ramos@student.demo', '09174666552', '2007-09-09', '20 Mabini St., Quezon City', 2, 1, 'active', '2026-11-27 19:57:38', 14, 2, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (12, 35, '2026-00012', 'Sofia', 'Aquino', 'sofia.aquino@student.demo', '09616653512', '2006-10-10', '21 Mabini St., Quezon City', 1, 2, 'active', '2026-11-27 19:57:38', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (13, 36, '2026-00013', 'Rafael', 'Torres', 'rafael.torres@student.demo', '09553192075', '2006-11-11', '22 Mabini St., Quezon City', 3, 2, 'active', '2026-11-27 19:57:38', 14, 3, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (14, NULL, '2026-00014', 'Bianca', 'Flores', 'bianca.flores@student.demo', '09261184605', '2006-12-12', '23 Mabini St., Quezon City', 4, 2, 'active', '2026-11-27 19:57:38', 14, 4, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (15, NULL, '2026-00015', 'Joshua', 'Castillo', 'joshua.castillo@student.demo', '09327842328', '2007-01-13', '24 Mabini St., Quezon City', 1, 1, 'active', '2026-11-27 19:57:38', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (16, NULL, '2026-00016', 'Nicole', 'Ramirez', 'nicole.ramirez@student.demo', '09648989550', '2007-02-14', '25 Mabini St., Quezon City', 2, 1, 'active', '2026-11-27 19:57:38', 14, 2, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (17, NULL, '2026-00017', 'Gabriel', 'Mercado', 'gabriel.mercado@student.demo', '09505035777', '2006-03-15', '26 Mabini St., Quezon City', 1, 2, 'active', '2026-11-27 19:57:38', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (18, NULL, '2026-00018', 'Patricia', 'Domingo', 'patricia.domingo@student.demo', '09613305244', '2007-04-16', '27 Mabini St., Quezon City', 3, 1, 'active', '2026-11-27 19:57:38', 14, 3, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (19, NULL, '2026-00019', 'Daniel', 'Soriano', 'daniel.soriano@student.demo', '09765467530', '2007-05-17', '28 Mabini St., Quezon City', 4, 1, 'active', '2026-11-27 19:57:38', 14, 4, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (20, NULL, '2026-00020', 'Isabel', 'Pascual', 'isabel.pascual@student.demo', '09177591117', '2007-06-18', '29 Mabini St., Quezon City', 1, 1, 'active', '2026-11-27 19:57:38', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (21, NULL, '2026-00021', 'Mark', 'Velasco', 'mark.velasco@student.demo', '09801611542', '2004-07-19', '30 Mabini St., Quezon City', 1, 4, 'graduated', '2026-11-27 19:57:38', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (22, NULL, '2026-00022', 'Jasmine', 'Cortez', 'jasmine.cortez@student.demo', '09399116785', '2006-08-20', '31 Mabini St., Quezon City', 2, 2, 'inactive', '2026-11-27 19:57:38', 14, 2, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (24, 19, '2026-00023', 'Jake', 'Hanma', 'hackerim871@gmail.com', NULL, NULL, NULL, 4, 1, 'active', '2026-11-29 11:09:08', NULL, NULL, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (31, 26, '2026-00024', 'Test', 'Mailer', 'kurtbusbus1+sis@gmail.com', NULL, NULL, NULL, 2, 1, 'active', '2026-11-29 11:51:54', NULL, 2, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (34, 29, '2026-00025', 'Public', 'Test', 'kurtbusbus1+pub@gmail.com', NULL, NULL, NULL, 2, 1, 'active', '2026-11-29 12:08:57', NULL, 2, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (35, 30, '2026-00026', 'IvanRey', 'Sercoso', 'sercosoivanrey@gmail.com', NULL, NULL, NULL, 2, 2, 'active', '2026-11-29 13:35:24', NULL, NULL, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (36, 31, '2026-00027', 'Ivan2', 'Sercoso2', 'imyeowoim@gmail.com', NULL, NULL, NULL, 2, 2, 'active', '2026-11-29 14:01:56', NULL, NULL, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (37, 32, '2026-00028', 'Tristan', 'Beatriz', 'beatriztristan91@gmail.com', NULL, NULL, NULL, 2, 2, 'active', '2026-11-29 15:17:38', NULL, NULL, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (38, 33, '2026-00029', 'Hania', 'Alonto', 'haniaalonto01@gmail.com', NULL, NULL, NULL, 2, 1, 'active', '2026-11-29 15:18:12', NULL, NULL, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (39, 34, '2026-00030', 'Ciel', 'Phantomhive', 'haniaalonto23@gmail.com', NULL, NULL, NULL, 4, 2, 'active', '2026-11-29 15:28:24', 14, 4, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (40, 37, '2026-00031', 'Trisha', 'Lim', 'trisha.lim@student.demo', '09171002740', '2007-09-21', '32 Mabini St., Quezon City', 4, 1, 'active', '2026-11-29 16:10:48', 14, 4, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (41, NULL, '2026-00032', 'Mateo', 'Reyes', 'mateo.reyes@student.demo', '09171002877', '2005-10-22', '33 Mabini St., Quezon City', 1, 3, 'active', '2026-11-29 16:10:48', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (42, NULL, '2026-00033', 'Camille', 'Navarro', 'camille.navarro@student.demo', '09171003014', '2005-11-23', '34 Mabini St., Quezon City', 1, 3, 'active', '2026-11-29 16:10:48', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (43, NULL, '2026-00034', 'Enzo', 'Villanueva', 'enzo.villanueva@student.demo', '09171003151', '2005-12-24', '35 Mabini St., Quezon City', 2, 3, 'active', '2026-11-29 16:10:48', 14, 2, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (44, NULL, '2026-00035', 'Angelo', 'Bautista', 'angelo.bautista@student.demo', '09171003288', '2004-01-25', '36 Mabini St., Quezon City', 1, 4, 'active', '2026-11-29 16:10:48', 16, 1, 1);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (45, NULL, '2026-00036', 'Hannah', 'Cruz', 'hannah.cruz@student.demo', '09171003425', '2004-02-01', '37 Mabini St., Quezon City', 2, 4, 'active', '2026-11-29 16:10:48', 14, 2, 1);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (46, NULL, '2026-00037', 'Jericho', 'Ramos', 'jericho.ramos@student.demo', '09171003562', '2005-03-02', '38 Mabini St., Quezon City', 3, 3, 'active', '2026-11-29 16:10:48', 14, 3, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (47, NULL, '2026-00038', 'Clarissa', 'Mendoza', 'clarissa.mendoza@student.demo', '09171003699', '2005-04-03', '39 Mabini St., Quezon City', 4, 3, 'active', '2026-11-29 16:10:48', 14, 4, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (48, NULL, '2026-00039', 'Patrick', 'Gonzales', 'patrick.gonzales@student.demo', '09171003836', '2006-05-04', '40 Mabini St., Quezon City', 1, 2, 'active', '2026-11-29 16:10:48', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (49, NULL, '2026-00040', 'Katrina', 'Salazar', 'katrina.salazar@student.demo', '09171003973', '2006-06-05', '41 Mabini St., Quezon City', 2, 2, 'active', '2026-11-29 16:10:48', 14, 2, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (50, NULL, '2026-00041', 'Francis', 'Tolentino', 'francis.tolentino@student.demo', '09171004110', '2006-07-06', '42 Mabini St., Quezon City', 3, 2, 'active', '2026-11-29 16:10:48', 14, 3, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (51, NULL, '2026-00042', 'Alyssa', 'Dizon', 'alyssa.dizon@student.demo', '09171004247', '2006-08-07', '43 Mabini St., Quezon City', 4, 2, 'active', '2026-11-29 16:10:48', 14, 4, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (52, NULL, '2026-00043', 'Kevin', 'Mercado', 'kevin.mercado@student.demo', '09171004384', '2007-09-08', '44 Mabini St., Quezon City', 1, 1, 'active', '2026-11-29 16:10:48', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (53, NULL, '2026-00044', 'Danica', 'Pascual', 'danica.pascual@student.demo', '09171004521', '2007-10-09', '45 Mabini St., Quezon City', 2, 1, 'active', '2026-11-29 16:10:48', 14, 2, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (54, NULL, '2026-00045', 'Christian', 'Fernandez', 'christian.fernandez@student.demo', '09171004658', '2007-11-10', '46 Mabini St., Quezon City', 3, 1, 'active', '2026-11-29 16:10:48', 14, 3, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (55, NULL, '2026-00046', 'Rica', 'Santiago', 'rica.santiago@student.demo', '09171004795', '2007-12-11', '47 Mabini St., Quezon City', 4, 1, 'active', '2026-11-29 16:10:48', 14, 4, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (56, NULL, '2026-00047', 'Vincent', 'Castillo', 'vincent.castillo@student.demo', '09171004932', '2004-01-12', '48 Mabini St., Quezon City', 1, 4, 'active', '2026-11-29 16:10:48', 16, 1, 1);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (57, NULL, '2026-00048', 'Nadia', 'Ocampo', 'nadia.ocampo@student.demo', '09171005069', '2004-02-13', '49 Mabini St., Quezon City', 3, 4, 'active', '2026-11-29 16:10:48', 14, 3, 1);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (58, NULL, '2026-00049', 'Jayson', 'Flores', 'jayson.flores@student.demo', '09171005206', '2005-03-14', '50 Mabini St., Quezon City', 2, 3, 'active', '2026-11-29 16:10:48', 14, 2, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (59, NULL, '2026-00050', 'Vanessa', 'Romero', 'vanessa.romero@student.demo', '09171005343', '2004-04-15', '51 Mabini St., Quezon City', 4, 4, 'active', '2026-11-29 16:10:48', 14, 4, 1);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (60, NULL, '2026-00051', 'Dominic', 'Evangelista', 'dominic.evangelista@student.demo', '09171005480', '2005-05-16', '52 Mabini St., Quezon City', 1, 3, 'active', '2026-11-29 16:10:48', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (61, NULL, '2026-00052', 'Bryan', 'Manalo', 'bryan.manalo@student.demo', '09171005617', '2007-06-17', '53 Mabini St., Quezon City', 2, 1, 'active', '2026-11-29 16:10:48', 14, 2, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (62, NULL, '2026-00053', 'Shaira', 'Padua', 'shaira.padua@student.demo', '09171005754', '2007-07-18', '54 Mabini St., Quezon City', 3, 1, 'active', '2026-11-29 16:10:48', 14, 3, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (63, NULL, '2026-00054', 'Kenneth', 'Velasco', 'kenneth.velasco@student.demo', '09171005891', '2006-08-19', '55 Mabini St., Quezon City', 1, 2, 'active', '2026-11-29 16:10:48', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (64, NULL, '2026-00055', 'Denise', 'Pangilinan', 'denise.pangilinan@student.demo', '09171006028', '2006-09-20', '56 Mabini St., Quezon City', 4, 2, 'active', '2026-11-29 16:10:48', 14, 4, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (65, NULL, '2026-00056', 'Lorenzo', 'De Guzman', 'lorenzo.deguzman@student.demo', '09171006165', '2004-10-21', '57 Mabini St., Quezon City', 1, 4, 'graduated', '2026-11-29 16:10:48', 16, 1, 0);
INSERT INTO "students" ("id", "user_id", "student_no", "first_name", "last_name", "email", "phone", "birthdate", "address", "program_id", "year_level", "status", "created_at", "adviser_user_id", "curriculum_id", "is_graduating") VALUES (66, 38, '2026-00057', 'Jomer', 'Busbus', 'kurtbusbusalt1@gmail.com', NULL, NULL, NULL, 2, 1, 'active', '2026-12-02 11:25:05', NULL, NULL, 0);

-- Table: sections (253 rows)
CREATE TABLE sections (
  id         INTEGER PRIMARY KEY AUTOINCREMENT,
  course_id  INTEGER NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
  term_id    INTEGER NOT NULL REFERENCES terms(id) ON DELETE CASCADE,
  code       TEXT    NOT NULL,                       -- e.g. BSIT-2A
  instructor TEXT    NULL,
  room       TEXT    NULL,
  capacity   INTEGER NOT NULL DEFAULT 40, instructor_user_id INTEGER NULL, grades_status TEXT NOT NULL DEFAULT 'draft', grades_submitted_at TEXT NULL, grades_submitted_by INTEGER NULL, grades_approved_at TEXT NULL, grades_approved_by INTEGER NULL,
  UNIQUE (course_id, term_id, code)
);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1, 1, 1, 'BSIT-1A', 'Prof. Cruz', 'Lab 1', 40, 14, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (8, 7, 1, 'BSIT-1A', 'Prof. Cruz', 'Lab 2', 40, 14, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (9, 3, 1, 'GEN-1A', 'Prof. Lim', 'Room 201', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (10, 4, 1, 'GEN-1A', 'Prof. Aquino', 'Room 202', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (11, 5, 1, 'GEN-1A', 'Coach Navarro', 'Gymnasium', 50, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (12, 6, 1, 'GEN-1A', 'Prof. Soriano', 'AVR', 60, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (13, 8, 1, 'BSIT-2A', 'Prof. Cruz', 'Lab 2', 40, 14, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (14, 10, 1, 'BSIT-2A', 'Prof. Santos', 'Lab 3', 35, 16, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (15, 11, 1, 'BSIT-2A', 'Prof. Reyes', 'Lab 1', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (16, 11, 1, 'BSIT-2B', 'Prof. Reyes', 'Lab 1', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (17, 12, 1, 'BSIT-2A', 'Prof. Garcia', 'Lab 4', 30, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (18, 14, 1, 'BSCS-2A', 'Prof. Bautista', 'Room 203', 40, NULL, 'submitted', '2026-12-02 11:30:05', 11, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (19, 15, 1, 'BSIS-1A', 'Prof. Villanueva', 'Room 204', 40, 16, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (20, 16, 1, 'BSEMC-1A', 'Prof. Dizon', 'Lab 4', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (28, 2, 1, 'GEN-1A', 'Prof. Lim', 'Room 201', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (29, 13, 1, 'BSCS-1A', 'Prof. Bautista', 'Room 203', 40, NULL, 'approved', '2026-12-01 10:19:54', 11, '2026-12-01 10:20:00', 11);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (30, 18, 1, 'BSIS-2A', 'Dr. Villanueva', 'Room 204', 35, 16, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (31, 19, 1, 'BSEMC-2A', 'Prof. Dizon', 'Lab 4', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (43, 51, 1, 'BSCS-1A', 'Prof. Cruz', 'Lab 3', 35, 14, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (44, 70, 1, 'BSIS-1A', 'Prof. Soriano', 'Room 204', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (45, 89, 1, 'BSEMC-1A', 'Prof. Dizon', 'Lab 4', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (46, 22, 1, 'GEN-2A', 'Prof. Aquino', 'Room 201', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (47, 23, 1, 'GEN-2A', 'Prof. Lim', 'Room 202', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (48, 31, 1, 'GEN-2A', 'Coach Navarro', 'Gymnasium', 50, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (49, 17, 1, 'BSCS-2A', 'Prof. Cruz', 'Lab 3', 35, 14, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (50, 53, 1, 'BSCS-2A', 'Prof. Bautista', 'Room 203', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (51, 54, 1, 'BSCS-2A', 'Prof. Garcia', 'Room 202', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (52, 72, 1, 'BSIS-2A', 'Prof. Soriano', 'Room 204', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (53, 73, 1, 'BSIS-2A', 'Prof. Garcia', 'Lab 3', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (54, 91, 1, 'BSEMC-2A', 'Prof. Dizon', 'Lab 4', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (55, 92, 1, 'BSEMC-2A', 'Prof. Reyes', 'Lab 4', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (56, 27, 1, 'GEN-3A', 'Prof. Torres', 'Room 201', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (57, 36, 1, 'BSIT-3A', 'Prof. Garcia', 'Lab 3', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (58, 38, 1, 'BSIT-3A', 'Dr. Villanueva', 'Lab 2', 35, 16, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (59, 39, 1, 'BSIT-3A', 'Prof. Cruz', 'Lab 2', 35, 14, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (60, 40, 1, 'BSIT-3A', 'Prof. Reyes', 'Lab 1', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (61, 58, 1, 'BSCS-3A', 'Prof. Bautista', 'Room 203', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (62, 59, 1, 'BSCS-3A', 'Prof. Bautista', 'Room 203', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (63, 60, 1, 'BSCS-3A', 'Prof. Garcia', 'Lab 3', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (64, 61, 1, 'BSCS-3A', 'Prof. Reyes', 'Room 201', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (65, 77, 1, 'BSIS-3A', 'Dr. Villanueva', 'Room 204', 40, 16, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (66, 78, 1, 'BSIS-3A', 'Prof. Soriano', 'Room 204', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (67, 79, 1, 'BSIS-3A', 'Prof. Garcia', 'Lab 2', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (68, 80, 1, 'BSIS-3A', 'Prof. Soriano', 'Room 204', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (69, 96, 1, 'BSEMC-3A', 'Prof. Dizon', 'AVR', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (70, 97, 1, 'BSEMC-3A', 'Prof. Reyes', 'AVR', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (71, 98, 1, 'BSEMC-3A', 'Prof. Reyes', 'Lab 1', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (72, 99, 1, 'BSEMC-3A', 'Prof. Aquino', 'Room 202', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (73, 28, 1, 'GEN-4A', 'Prof. Cruz', 'AVR', 50, 14, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (74, 26, 1, 'GEN-4A', 'Prof. Navarro', 'AVR', 50, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (75, 44, 1, 'BSIT-4A', 'Dr. Villanueva', 'Room 201', 40, 16, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (76, 46, 1, 'BSIT-4A', 'Prof. Lim', 'Room 203', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (77, 47, 1, 'BSIT-4A', 'Prof. Reyes', 'Lab 1', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (78, 48, 1, 'BSIT-4A', 'Prof. Garcia', 'Lab 2', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (79, 65, 1, 'BSCS-4A', 'Prof. Bautista', 'Room 203', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (80, 66, 1, 'BSCS-4A', 'Prof. Bautista', 'Lab 3', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (81, 67, 1, 'BSCS-4A', 'Prof. Bautista', 'Room 203', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (82, 68, 1, 'BSCS-4A', 'Prof. Reyes', 'Lab 2', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (83, 83, 1, 'BSIS-4A', 'Dr. Villanueva', 'Room 204', 40, 16, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (84, 84, 1, 'BSIS-4A', 'Prof. Soriano', 'Room 204', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (85, 85, 1, 'BSIS-4A', 'Prof. Soriano', 'Room 204', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (86, 102, 1, 'BSEMC-4A', 'Prof. Dizon', 'AVR', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (87, 103, 1, 'BSEMC-4A', 'Prof. Dizon', 'Lab 1', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (88, 104, 1, 'BSEMC-4A', 'Prof. Lim', 'Room 202', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1601, 4, 4, 'GEN-1A', 'Prof. Aquino', 'Room 201', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1602, 20, 4, 'GEN-1A', 'Prof. Lim', 'Room 202', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1603, 21, 4, 'GEN-1A', 'Prof. Lim', 'Room 203', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1604, 2, 4, 'GEN-1B', 'Prof. Lim', 'Room 201', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1605, 30, 4, 'GEN-1A', 'Coach Navarro', 'Gymnasium', 50, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1606, 33, 4, 'GEN-1A', 'Prof. Soriano', 'AVR', 60, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1607, 34, 4, 'BSIT-1A', 'Prof. Cruz', 'Lab 1', 40, 14, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1608, 52, 4, 'BSCS-1A', 'Prof. Bautista', 'Lab 2', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1609, 71, 4, 'BSIS-1A', 'Dr. Villanueva', 'Room 204', 40, 16, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1610, 90, 4, 'BSEMC-1A', 'Prof. Dizon', 'Lab 4', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1611, 23, 4, 'GEN-2A', 'Prof. Lim', 'Room 201', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1612, 24, 4, 'GEN-2A', 'Prof. Aquino', 'Room 202', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1613, 25, 4, 'GEN-2A', 'Prof. Aquino', 'Room 202', 45, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1614, 32, 4, 'GEN-2A', 'Coach Navarro', 'Gymnasium', 50, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1615, 9, 4, 'BSIT-2A', 'Dr. Villanueva', 'Lab 2', 40, 16, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1616, 35, 4, 'BSIT-2A', 'Prof. Garcia', 'Lab 4', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1617, 37, 4, 'BSIT-2A', 'Prof. Reyes', 'Lab 1', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1618, 37, 4, 'BSIT-2W', 'Prof. Cruz', 'Lab 3', 2, 14, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1619, 55, 4, 'BSCS-2A', 'Prof. Bautista', 'Room 203', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1620, 56, 4, 'BSCS-2A', 'Prof. Cruz', 'Lab 2', 40, 14, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1621, 57, 4, 'BSCS-2A', 'Prof. Bautista', 'Room 203', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1622, 74, 4, 'BSIS-2A', 'Prof. Soriano', 'Room 204', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1623, 75, 4, 'BSIS-2A', 'Dr. Villanueva', 'Room 204', 40, 16, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1624, 76, 4, 'BSIS-2A', 'Prof. Garcia', 'Lab 3', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1625, 93, 4, 'BSEMC-2A', 'Prof. Dizon', 'Lab 4', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1626, 94, 4, 'BSEMC-2A', 'Prof. Dizon', 'AVR', 40, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1627, 95, 4, 'BSEMC-2A', 'Prof. Reyes', 'Lab 4', 35, NULL, 'draft', NULL, NULL, NULL, NULL);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1628, 2, 7, 'GEN-H', 'Prof. Faculty 1', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1629, 3, 7, 'GEN-H', 'Prof. Faculty 2', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1630, 1, 7, 'BSIT-H', 'Prof. Cruz', 'Room 203', 35, 14, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1631, 7, 7, 'BSIT-H', 'Faculty #103', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1632, 5, 7, 'GEN-H', 'Prof. Faculty 5', 'Gymnasium', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1633, 6, 7, 'GEN-H', 'Prof. Faculty 6', 'AVR', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1634, 4, 3, 'GEN-H', 'Prof. Faculty 1', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1635, 20, 3, 'GEN-H', 'Prof. Faculty 2', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1636, 21, 3, 'GEN-H', 'Prof. Faculty 3', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1637, 34, 3, 'BSIT-H', 'Prof. Faculty 4', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1638, 30, 3, 'GEN-H', 'Prof. Faculty 5', 'Gymnasium', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1639, 33, 3, 'GEN-H', 'Prof. Faculty 6', 'AVR', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1640, 4, 7, 'GEN-H', 'Faculty #106', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1641, 13, 7, 'BSCS-H', 'Faculty #107', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1642, 51, 7, 'BSCS-H', 'Prof. Faculty 3', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1643, 2, 3, 'GEN-H', 'Faculty #106', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1644, 52, 3, 'BSCS-H', 'Faculty #107', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1645, 15, 7, 'BSIS-H', 'Dr. Villanueva', 'Room 202', 35, 16, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1646, 70, 7, 'BSIS-H', 'Prof. Faculty 5', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1647, 71, 3, 'BSIS-H', 'Prof. Faculty 3', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1648, 16, 7, 'BSEMC-H', 'Prof. Faculty 6', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1649, 89, 7, 'BSEMC-H', 'Prof. Faculty 1', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1650, 90, 3, 'BSEMC-H', 'Prof. Faculty 4', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1651, 27, 5, 'GEN-H', 'Prof. Faculty 1', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1652, 36, 5, 'BSIT-H', 'Prof. Faculty 2', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1653, 38, 5, 'BSIT-H', 'Dr. Villanueva', 'Room 203', 35, 16, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1654, 39, 5, 'BSIT-H', 'Prof. Faculty 4', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1655, 40, 5, 'BSIT-H', 'Prof. Faculty 5', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1656, 26, 6, 'GEN-H', 'Prof. Faculty 1', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1657, 41, 6, 'BSIT-H', 'Prof. Faculty 2', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1658, 42, 6, 'BSIT-H', 'Prof. Faculty 3', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1659, 43, 6, 'BSIT-H', 'Prof. Faculty 4', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1660, 50, 6, 'BSIT-H', 'Prof. Faculty 5', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1661, 28, 7, 'BSCS-H', 'Prof. Faculty 2', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1662, 44, 7, 'BSIT-H', 'Faculty #115', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1663, 46, 7, 'BSIT-H', 'Prof. Faculty 4', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1664, 47, 7, 'BSIT-H', 'Prof. Faculty 5', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1665, 48, 7, 'BSIT-H', 'Prof. Faculty 6', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1666, 29, 3, 'BSCS-H', 'Prof. Faculty 5', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1667, 45, 3, 'BSIT-H', 'Prof. Faculty 6', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1668, 49, 3, 'BSIT-H', 'Prof. Faculty 1', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1669, 2, 5, 'GEN-H', 'Prof. Faculty 6', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1670, 3, 5, 'GEN-H', 'Faculty #106', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1671, 1, 5, 'BSIT-H', 'Prof. Cruz', 'Lab 4', 35, 14, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1672, 7, 5, 'BSIT-H', 'Prof. Cruz', 'Room 201', 35, 14, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1673, 5, 5, 'GEN-H', 'Prof. Faculty 4', 'Gymnasium', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1674, 6, 5, 'GEN-H', 'Prof. Faculty 5', 'AVR', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1675, 4, 6, 'GEN-H', 'Prof. Faculty 6', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1676, 20, 6, 'GEN-H', 'Faculty #106', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1677, 21, 6, 'GEN-H', 'Faculty #107', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1678, 34, 6, 'BSIT-H', 'Prof. Faculty 3', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1679, 30, 6, 'GEN-H', 'Prof. Faculty 4', 'Gymnasium', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1680, 33, 6, 'GEN-H', 'Prof. Faculty 5', 'AVR', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1681, 22, 7, 'GEN-H', 'Prof. Faculty 1', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1682, 8, 7, 'BSIT-H', 'Prof. Cruz', 'Room 204', 35, 14, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1683, 10, 7, 'BSIT-H', 'Dr. Villanueva', 'Lab 1', 35, 16, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1684, 11, 7, 'BSIT-H', 'Prof. Faculty 4', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1685, 12, 7, 'BSIT-H', 'Faculty #124', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1686, 31, 7, 'GEN-H', 'Prof. Faculty 6', 'Gymnasium', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1687, 23, 3, 'GEN-H', 'Prof. Faculty 2', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1688, 24, 3, 'GEN-H', 'Faculty #115', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1689, 25, 3, 'GEN-H', 'Faculty #116', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1690, 9, 3, 'BSIT-H', 'Prof. Faculty 5', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1691, 35, 3, 'BSIT-H', 'Prof. Faculty 6', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1692, 37, 3, 'BSIT-H', 'Prof. Faculty 1', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1693, 32, 3, 'GEN-H', 'Prof. Faculty 2', 'Gymnasium', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1694, 4, 5, 'GEN-H', 'Prof. Faculty 6', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1695, 13, 5, 'BSCS-H', 'Prof. Faculty 1', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1696, 51, 5, 'BSCS-H', 'Prof. Faculty 2', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1697, 2, 6, 'GEN-H', 'Prof. Faculty 6', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1698, 52, 6, 'BSCS-H', 'Prof. Faculty 1', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1699, 14, 7, 'BSCS-H', 'Prof. Faculty 1', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1700, 17, 7, 'BSCS-H', 'Prof. Faculty 2', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1701, 53, 7, 'BSCS-H', 'Prof. Cruz', 'Room 203', 35, 14, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1702, 54, 7, 'BSCS-H', 'Faculty #128', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1703, 55, 3, 'BSCS-H', 'Prof. Faculty 3', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1704, 56, 3, 'BSCS-H', 'Prof. Faculty 4', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1705, 57, 3, 'BSCS-H', 'Faculty #124', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1706, 22, 5, 'GEN-H', 'Prof. Faculty 3', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1707, 8, 5, 'BSIT-H', 'Faculty #115', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1708, 10, 5, 'BSIT-H', 'Dr. Villanueva', 'Room 201', 35, 16, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1709, 11, 5, 'BSIT-H', 'Prof. Faculty 6', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1710, 12, 5, 'BSIT-H', 'Prof. Cruz', 'Room 203', 35, 14, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1711, 31, 5, 'GEN-H', 'Prof. Faculty 2', 'Gymnasium', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1712, 23, 6, 'GEN-H', 'Prof. Faculty 2', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1713, 24, 6, 'GEN-H', 'Faculty #115', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1714, 25, 6, 'GEN-H', 'Prof. Faculty 4', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1715, 9, 6, 'BSIT-H', 'Prof. Faculty 5', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1716, 35, 6, 'BSIT-H', 'Prof. Faculty 6', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1717, 37, 6, 'BSIT-H', 'Prof. Faculty 1', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1718, 32, 6, 'GEN-H', 'Prof. Faculty 2', 'Gymnasium', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1719, 27, 7, 'GEN-H', 'Prof. Faculty 5', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1720, 36, 7, 'BSIT-H', 'Prof. Faculty 6', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1721, 38, 7, 'BSIT-H', 'Faculty #133', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1722, 39, 7, 'BSIT-H', 'Faculty #132', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1723, 40, 7, 'BSIT-H', 'Prof. Faculty 3', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1724, 26, 3, 'GEN-H', 'Faculty #125', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1725, 41, 3, 'BSIT-H', 'Prof. Faculty 1', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1726, 42, 3, 'BSIT-H', 'Prof. Faculty 2', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1727, 43, 3, 'BSIT-H', 'Prof. Faculty 3', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1728, 50, 3, 'BSIT-H', 'Prof. Faculty 4', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1729, 14, 5, 'BSCS-H', 'Prof. Faculty 3', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1730, 17, 5, 'BSCS-H', 'Prof. Faculty 4', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1731, 53, 5, 'BSCS-H', 'Faculty #123', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1732, 54, 5, 'BSCS-H', 'Faculty #124', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1733, 55, 6, 'BSCS-H', 'Prof. Faculty 3', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1734, 56, 6, 'BSCS-H', 'Prof. Faculty 4', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1735, 57, 6, 'BSCS-H', 'Faculty #124', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1736, 58, 7, 'BSCS-H', 'Prof. Faculty 4', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1737, 59, 7, 'BSCS-H', 'Prof. Faculty 5', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1738, 60, 7, 'BSCS-H', 'Faculty #137', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1739, 61, 7, 'BSCS-H', 'Prof. Faculty 1', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1740, 62, 3, 'BSCS-H', 'Prof. Faculty 5', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1741, 63, 3, 'BSCS-H', 'Prof. Faculty 6', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1742, 64, 3, 'BSCS-H', 'Faculty #133', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1743, 15, 5, 'BSIS-H', 'Dr. Villanueva', 'Room 201', 35, 16, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1744, 70, 5, 'BSIS-H', 'Prof. Faculty 2', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1745, 71, 6, 'BSIS-H', 'Faculty #124', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1746, 23, 7, 'GEN-H', 'Prof. Faculty 2', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1747, 18, 7, 'BSIS-H', 'Faculty #142', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1748, 72, 7, 'BSIS-H', 'Faculty #141', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1749, 73, 7, 'BSIS-H', 'Prof. Faculty 5', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1750, 74, 3, 'BSIS-H', 'Faculty #134', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1751, 75, 3, 'BSIS-H', 'Prof. Faculty 3', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1752, 76, 3, 'BSIS-H', 'Prof. Faculty 4', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1753, 16, 5, 'BSEMC-H', 'Prof. Faculty 3', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1754, 89, 5, 'BSEMC-H', 'Prof. Faculty 4', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1755, 90, 6, 'BSEMC-H', 'Prof. Faculty 1', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1756, 19, 7, 'BSEMC-H', 'Prof. Faculty 6', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1757, 91, 7, 'BSEMC-H', 'Prof. Faculty 1', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1758, 92, 7, 'BSEMC-H', 'Prof. Faculty 2', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1759, 93, 3, 'BSEMC-H', 'Prof. Faculty 5', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1760, 94, 3, 'BSEMC-H', 'Prof. Faculty 6', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1761, 95, 3, 'BSEMC-H', 'Prof. Faculty 1', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1762, 23, 5, 'GEN-H', 'Prof. Faculty 5', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1763, 18, 5, 'BSIS-H', 'Faculty #129', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1764, 72, 5, 'BSIS-H', 'Faculty #132', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1765, 73, 5, 'BSIS-H', 'Faculty #133', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1766, 74, 6, 'BSIS-H', 'Prof. Faculty 2', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1767, 75, 6, 'BSIS-H', 'Prof. Faculty 3', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1768, 76, 6, 'BSIS-H', 'Prof. Faculty 4', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1769, 77, 7, 'BSIS-H', 'Dr. Villanueva', 'Lab 1', 35, 16, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1770, 78, 7, 'BSIS-H', 'Prof. Faculty 4', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1771, 79, 7, 'BSIS-H', 'Faculty #151', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1772, 80, 7, 'BSIS-H', 'Faculty #150', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1773, 108, 3, 'GEN-H', 'Prof. Faculty 2', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1774, 81, 3, 'BSIS-H', 'Faculty #142', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1775, 82, 3, 'BSIS-H', 'Faculty #143', 'Lab 4', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1776, 88, 3, 'BSIS-H', 'Prof. Faculty 5', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1777, 19, 5, 'BSEMC-H', 'Prof. Faculty 3', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1778, 91, 5, 'BSEMC-H', 'Prof. Faculty 4', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1779, 92, 5, 'BSEMC-H', 'Prof. Faculty 5', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2025-01-06 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1780, 93, 6, 'BSEMC-H', 'Prof. Faculty 5', 'Lab 1', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1781, 94, 6, 'BSEMC-H', 'Prof. Faculty 6', 'Lab 2', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1782, 95, 6, 'BSEMC-H', 'Faculty #133', 'Lab 3', 35, NULL, 'approved', NULL, NULL, '2025-06-16 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1783, 96, 7, 'BSEMC-H', 'Prof. Faculty 1', 'Room 201', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1784, 97, 7, 'BSEMC-H', 'Prof. Faculty 2', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1785, 98, 7, 'BSEMC-H', 'Prof. Faculty 3', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1786, 99, 7, 'BSEMC-H', 'Prof. Faculty 4', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2026-01-05 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1787, 100, 3, 'BSEMC-H', 'Prof. Faculty 6', 'Room 202', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1788, 101, 3, 'BSEMC-H', 'Prof. Faculty 1', 'Room 203', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);
INSERT INTO "sections" ("id", "course_id", "term_id", "code", "instructor", "room", "capacity", "instructor_user_id", "grades_status", "grades_submitted_at", "grades_submitted_by", "grades_approved_at", "grades_approved_by") VALUES (1789, 107, 3, 'BSEMC-H', 'Prof. Faculty 2', 'Room 204', 35, NULL, 'approved', NULL, NULL, '2026-06-15 17:00:00', 16);

-- Table: section_meetings (438 rows)
CREATE TABLE section_meetings (
  id         INTEGER PRIMARY KEY AUTOINCREMENT,
  section_id INTEGER NOT NULL REFERENCES sections(id) ON DELETE CASCADE,
  day        INTEGER NOT NULL,                       -- 1 = Monday ... 7 = Sunday
  start_time TEXT    NOT NULL,                       -- HH:MM:SS
  end_time   TEXT    NOT NULL
);
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (1, 1, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (13, 8, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (14, 8, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (15, 9, 5, '08:00:00', '11:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (16, 10, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (17, 10, 5, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (18, 11, 6, '08:00:00', '10:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (19, 12, 6, '13:00:00', '16:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (20, 13, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (21, 13, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (22, 14, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (23, 14, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (24, 15, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (25, 15, 3, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (26, 16, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (27, 16, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (28, 17, 2, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (29, 17, 4, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (30, 18, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (31, 18, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (32, 19, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (33, 19, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (34, 20, 1, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (35, 20, 3, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (49, 28, 1, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (50, 28, 3, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (51, 29, 2, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (52, 29, 4, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (53, 30, 5, '13:00:00', '16:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (54, 31, 5, '08:00:00', '11:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (73, 1, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (74, 43, 1, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (75, 43, 3, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (76, 44, 2, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (77, 44, 4, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (78, 45, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (79, 45, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (80, 46, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (81, 46, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (82, 47, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (83, 47, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (84, 48, 6, '10:00:00', '12:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (85, 49, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (86, 49, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (87, 50, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (88, 50, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (89, 51, 1, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (90, 51, 3, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (91, 52, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (92, 52, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (93, 53, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (94, 53, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (95, 54, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (96, 54, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (97, 55, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (98, 55, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (99, 57, 5, '08:00:00', '11:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (100, 58, 1, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (101, 58, 3, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (102, 59, 2, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (103, 59, 4, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (104, 60, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (105, 60, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (106, 61, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (107, 61, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (108, 62, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (109, 62, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (110, 63, 1, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (111, 63, 3, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (112, 64, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (113, 64, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (114, 65, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (115, 65, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (116, 66, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (117, 66, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (118, 67, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (119, 67, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (120, 68, 1, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (121, 68, 3, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (122, 69, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (123, 69, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (124, 70, 2, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (125, 70, 4, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (126, 71, 5, '08:00:00', '11:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (127, 72, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (128, 72, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (129, 73, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (130, 73, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (131, 75, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (132, 75, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (133, 78, 5, '13:00:00', '16:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (134, 79, 5, '08:00:00', '11:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (135, 80, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (136, 80, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (137, 81, 1, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (138, 81, 3, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (139, 82, 2, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (140, 82, 4, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (141, 83, 6, '08:00:00', '11:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (142, 84, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (143, 84, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (144, 85, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (145, 85, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (146, 87, 2, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (147, 87, 4, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (148, 88, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (149, 88, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (796, 56, 5, '13:00:00', '16:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (797, 74, 5, '13:00:00', '16:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (798, 76, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (799, 76, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (800, 77, 1, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (801, 77, 3, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (802, 86, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (803, 86, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2742, 1601, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2743, 1601, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2744, 1602, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2745, 1602, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2746, 1603, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2747, 1603, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2748, 1604, 5, '13:00:00', '16:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2749, 1605, 6, '08:00:00', '10:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2750, 1606, 6, '13:00:00', '16:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2751, 1607, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2752, 1607, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2753, 1608, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2754, 1608, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2755, 1609, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2756, 1609, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2757, 1610, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2758, 1610, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2759, 1611, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2760, 1611, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2761, 1612, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2762, 1612, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2763, 1613, 5, '08:00:00', '11:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2764, 1614, 6, '10:00:00', '12:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2765, 1615, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2766, 1615, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2767, 1616, 1, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2768, 1616, 3, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2769, 1617, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2770, 1617, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2771, 1618, 5, '13:00:00', '16:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2772, 1619, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2773, 1619, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2774, 1620, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2775, 1620, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2776, 1621, 2, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2777, 1621, 4, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2778, 1622, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2779, 1622, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2780, 1623, 1, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2781, 1623, 3, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2782, 1624, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2783, 1624, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2784, 1625, 2, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2785, 1625, 4, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2786, 1626, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2787, 1626, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2788, 1627, 5, '08:00:00', '11:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2789, 1628, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2790, 1628, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2791, 1629, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2792, 1629, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2793, 1630, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2794, 1630, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2795, 1631, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2796, 1632, 5, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2797, 1633, 6, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2798, 1634, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2799, 1634, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2800, 1635, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2801, 1635, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2802, 1636, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2803, 1636, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2804, 1637, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2805, 1637, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2806, 1638, 5, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2807, 1639, 6, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2808, 1640, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2809, 1641, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2810, 1642, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2811, 1642, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2812, 1643, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2813, 1644, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2814, 1645, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2815, 1645, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2816, 1646, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2817, 1646, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2818, 1647, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2819, 1647, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2820, 1648, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2821, 1648, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2822, 1649, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2823, 1649, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2824, 1650, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2825, 1650, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2826, 1651, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2827, 1651, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2828, 1652, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2829, 1652, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2830, 1653, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2831, 1653, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2832, 1654, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2833, 1654, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2834, 1655, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2835, 1655, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2836, 1656, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2837, 1656, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2838, 1657, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2839, 1657, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2840, 1658, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2841, 1658, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2842, 1659, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2843, 1659, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2844, 1660, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2845, 1660, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2846, 1661, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2847, 1661, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2848, 1662, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2849, 1663, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2850, 1663, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2851, 1664, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2852, 1664, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2853, 1665, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2854, 1665, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2855, 1666, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2856, 1666, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2857, 1667, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2858, 1667, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2859, 1668, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2860, 1668, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2861, 1669, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2862, 1669, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2863, 1670, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2864, 1671, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2865, 1671, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2866, 1672, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2867, 1672, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2868, 1673, 6, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2869, 1674, 5, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2870, 1675, 1, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2871, 1675, 3, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2872, 1676, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2873, 1677, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2874, 1678, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2875, 1678, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2876, 1679, 6, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2877, 1680, 5, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2878, 1681, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2879, 1681, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2880, 1682, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2881, 1682, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2882, 1683, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2883, 1683, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2884, 1684, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2885, 1684, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2886, 1685, 4, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2887, 1686, 6, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2888, 1687, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2889, 1687, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2890, 1688, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2891, 1689, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2892, 1690, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2893, 1690, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2894, 1691, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2895, 1691, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2896, 1692, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2897, 1692, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2898, 1693, 6, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2899, 1694, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2900, 1694, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2901, 1695, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2902, 1695, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2903, 1696, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2904, 1696, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2905, 1697, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2906, 1697, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2907, 1698, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2908, 1698, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2909, 1699, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2910, 1699, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2911, 1700, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2912, 1700, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2913, 1701, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2914, 1701, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2915, 1702, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2916, 1703, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2917, 1703, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2918, 1704, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2919, 1704, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2920, 1705, 4, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2921, 1706, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2922, 1706, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2923, 1707, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2924, 1708, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2925, 1708, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2926, 1709, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2927, 1709, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2928, 1710, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2929, 1710, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2930, 1711, 6, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2931, 1712, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2932, 1712, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2933, 1713, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2934, 1714, 2, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2935, 1714, 4, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2936, 1715, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2937, 1715, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2938, 1716, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2939, 1716, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2940, 1717, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2941, 1717, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2942, 1718, 6, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2943, 1719, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2944, 1719, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2945, 1720, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2946, 1720, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2947, 1721, 5, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2948, 1722, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2949, 1723, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2950, 1723, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2951, 1724, 4, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2952, 1725, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2953, 1725, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2954, 1726, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2955, 1726, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2956, 1727, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2957, 1727, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2958, 1728, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2959, 1728, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2960, 1729, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2961, 1729, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2962, 1730, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2963, 1730, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2964, 1731, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2965, 1732, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2966, 1733, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2967, 1733, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2968, 1734, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2969, 1734, 3, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2970, 1735, 4, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2971, 1736, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2972, 1736, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2973, 1737, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2974, 1737, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2975, 1738, 4, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2976, 1739, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2977, 1739, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2978, 1740, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2979, 1740, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2980, 1741, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2981, 1741, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2982, 1742, 5, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2983, 1743, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2984, 1743, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2985, 1744, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2986, 1744, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2987, 1745, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2988, 1746, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2989, 1746, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2990, 1747, 6, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2991, 1748, 4, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2992, 1749, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2993, 1749, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2994, 1750, 5, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2995, 1751, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2996, 1751, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2997, 1752, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2998, 1752, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (2999, 1753, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3000, 1753, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3001, 1754, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3002, 1754, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3003, 1755, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3004, 1755, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3005, 1756, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3006, 1756, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3007, 1757, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3008, 1757, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3009, 1758, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3010, 1758, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3011, 1759, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3012, 1759, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3013, 1760, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3014, 1760, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3015, 1761, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3016, 1761, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3017, 1762, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3018, 1762, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3019, 1763, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3020, 1764, 4, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3021, 1765, 4, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3022, 1766, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3023, 1766, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3024, 1767, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3025, 1767, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3026, 1768, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3027, 1768, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3028, 1769, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3029, 1769, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3030, 1770, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3031, 1770, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3032, 1771, 1, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3033, 1772, 5, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3034, 1773, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3035, 1773, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3036, 1774, 6, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3037, 1775, 6, '08:00:00', '09:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3038, 1776, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3039, 1776, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3040, 1777, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3041, 1777, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3042, 1778, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3043, 1778, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3044, 1779, 1, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3045, 1779, 3, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3046, 1780, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3047, 1780, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3048, 1781, 2, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3049, 1781, 4, '10:00:00', '11:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3050, 1782, 5, '16:30:00', '18:00:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3051, 1783, 1, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3052, 1783, 3, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3053, 1784, 1, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3054, 1784, 3, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3055, 1785, 1, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3056, 1785, 3, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3057, 1786, 1, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3058, 1786, 3, '15:00:00', '16:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3059, 1787, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3060, 1787, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3061, 1788, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3062, 1788, 4, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3063, 1789, 2, '13:00:00', '14:30:00');
INSERT INTO "section_meetings" ("id", "section_id", "day", "start_time", "end_time") VALUES (3064, 1789, 4, '13:00:00', '14:30:00');

-- Table: exam_schedules (122 rows)
CREATE TABLE exam_schedules (
        id INTEGER PRIMARY KEY AUTOINCREMENT, section_id INTEGER NOT NULL REFERENCES sections(id) ON DELETE CASCADE,
        kind TEXT NOT NULL CHECK (kind IN ('midterm','final')), exam_date TEXT NOT NULL, start_time TEXT NOT NULL, end_time TEXT NOT NULL,
        room TEXT NULL, UNIQUE (section_id, kind));
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (1, 1, 'midterm', '2026-10-12', '08:00:00', '10:00:00', 'Lab 1');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (2, 1, 'final', '2026-12-14', '08:00:00', '10:00:00', 'Lab 1');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (3, 8, 'midterm', '2026-10-12', '10:30:00', '12:30:00', 'Lab 2');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (4, 8, 'final', '2026-12-14', '10:30:00', '12:30:00', 'Lab 2');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (5, 28, 'midterm', '2026-10-12', '13:30:00', '15:30:00', 'Room 201');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (6, 28, 'final', '2026-12-14', '13:30:00', '15:30:00', 'Room 201');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (7, 9, 'midterm', '2026-10-12', '16:00:00', '18:00:00', 'Room 201');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (8, 9, 'final', '2026-12-14', '16:00:00', '18:00:00', 'Room 201');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (9, 10, 'midterm', '2026-10-12', '08:00:00', '10:00:00', 'Room 202');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (10, 10, 'final', '2026-12-14', '08:00:00', '10:00:00', 'Room 202');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (11, 29, 'midterm', '2026-10-12', '10:30:00', '12:30:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (12, 29, 'final', '2026-12-14', '10:30:00', '12:30:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (13, 43, 'midterm', '2026-10-12', '13:30:00', '15:30:00', 'Lab 3');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (14, 43, 'final', '2026-12-14', '13:30:00', '15:30:00', 'Lab 3');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (15, 19, 'midterm', '2026-10-12', '10:30:00', '12:30:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (16, 19, 'final', '2026-12-14', '10:30:00', '12:30:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (17, 44, 'midterm', '2026-10-12', '13:30:00', '15:30:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (18, 44, 'final', '2026-12-14', '13:30:00', '15:30:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (19, 20, 'midterm', '2026-10-12', '10:30:00', '12:30:00', 'Lab 4');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (20, 20, 'final', '2026-12-14', '10:30:00', '12:30:00', 'Lab 4');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (21, 45, 'midterm', '2026-10-12', '13:30:00', '15:30:00', 'Lab 4');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (22, 45, 'final', '2026-12-14', '13:30:00', '15:30:00', 'Lab 4');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (23, 46, 'midterm', '2026-10-12', '08:00:00', '10:00:00', 'Room 201');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (24, 46, 'final', '2026-12-14', '08:00:00', '10:00:00', 'Room 201');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (25, 47, 'midterm', '2026-10-12', '10:30:00', '12:30:00', 'Room 202');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (26, 47, 'final', '2026-12-14', '10:30:00', '12:30:00', 'Room 202');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (27, 13, 'midterm', '2026-10-12', '13:30:00', '15:30:00', 'Lab 2');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (28, 13, 'final', '2026-12-14', '13:30:00', '15:30:00', 'Lab 2');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (29, 14, 'midterm', '2026-10-12', '10:30:00', '12:30:00', 'Lab 3');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (30, 14, 'final', '2026-12-14', '10:30:00', '12:30:00', 'Lab 3');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (31, 15, 'midterm', '2026-10-12', '16:00:00', '18:00:00', 'Lab 1');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (32, 15, 'final', '2026-12-14', '16:00:00', '18:00:00', 'Lab 1');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (33, 16, 'midterm', '2026-10-13', '08:00:00', '10:00:00', 'Lab 1');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (34, 16, 'final', '2026-12-15', '08:00:00', '10:00:00', 'Lab 1');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (35, 17, 'midterm', '2026-10-13', '10:30:00', '12:30:00', 'Lab 4');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (36, 17, 'final', '2026-12-15', '10:30:00', '12:30:00', 'Lab 4');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (37, 18, 'midterm', '2026-10-12', '13:30:00', '15:30:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (38, 18, 'final', '2026-12-14', '13:30:00', '15:30:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (39, 49, 'midterm', '2026-10-12', '16:00:00', '18:00:00', 'Lab 3');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (40, 49, 'final', '2026-12-14', '16:00:00', '18:00:00', 'Lab 3');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (41, 50, 'midterm', '2026-10-13', '08:00:00', '10:00:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (42, 50, 'final', '2026-12-15', '08:00:00', '10:00:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (43, 51, 'midterm', '2026-10-13', '10:30:00', '12:30:00', 'Room 202');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (44, 51, 'final', '2026-12-15', '10:30:00', '12:30:00', 'Room 202');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (45, 30, 'midterm', '2026-10-12', '16:00:00', '18:00:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (46, 30, 'final', '2026-12-14', '16:00:00', '18:00:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (47, 52, 'midterm', '2026-10-13', '08:00:00', '10:00:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (48, 52, 'final', '2026-12-15', '08:00:00', '10:00:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (49, 53, 'midterm', '2026-10-13', '10:30:00', '12:30:00', 'Lab 3');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (50, 53, 'final', '2026-12-15', '10:30:00', '12:30:00', 'Lab 3');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (51, 31, 'midterm', '2026-10-12', '16:00:00', '18:00:00', 'Lab 4');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (52, 31, 'final', '2026-12-14', '16:00:00', '18:00:00', 'Lab 4');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (53, 54, 'midterm', '2026-10-13', '08:00:00', '10:00:00', 'Lab 4');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (54, 54, 'final', '2026-12-15', '08:00:00', '10:00:00', 'Lab 4');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (55, 55, 'midterm', '2026-10-13', '13:30:00', '15:30:00', 'Lab 4');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (56, 55, 'final', '2026-12-15', '13:30:00', '15:30:00', 'Lab 4');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (57, 56, 'midterm', '2026-10-12', '10:30:00', '12:30:00', 'Room 201');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (58, 56, 'final', '2026-12-14', '10:30:00', '12:30:00', 'Room 201');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (59, 57, 'midterm', '2026-10-12', '08:00:00', '10:00:00', 'Lab 3');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (60, 57, 'final', '2026-12-14', '08:00:00', '10:00:00', 'Lab 3');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (61, 58, 'midterm', '2026-10-12', '16:00:00', '18:00:00', 'Lab 2');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (62, 58, 'final', '2026-12-14', '16:00:00', '18:00:00', 'Lab 2');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (63, 59, 'midterm', '2026-10-13', '08:00:00', '10:00:00', 'Lab 2');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (64, 59, 'final', '2026-12-15', '08:00:00', '10:00:00', 'Lab 2');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (65, 60, 'midterm', '2026-10-12', '13:30:00', '15:30:00', 'Lab 1');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (66, 60, 'final', '2026-12-14', '13:30:00', '15:30:00', 'Lab 1');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (67, 61, 'midterm', '2026-10-12', '08:00:00', '10:00:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (68, 61, 'final', '2026-12-14', '08:00:00', '10:00:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (69, 62, 'midterm', '2026-10-12', '16:00:00', '18:00:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (70, 62, 'final', '2026-12-14', '16:00:00', '18:00:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (71, 63, 'midterm', '2026-10-13', '08:00:00', '10:00:00', 'Lab 3');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (72, 63, 'final', '2026-12-15', '08:00:00', '10:00:00', 'Lab 3');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (73, 64, 'midterm', '2026-10-13', '10:30:00', '12:30:00', 'Room 201');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (74, 64, 'final', '2026-12-15', '10:30:00', '12:30:00', 'Room 201');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (75, 65, 'midterm', '2026-10-12', '08:00:00', '10:00:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (76, 65, 'final', '2026-12-14', '08:00:00', '10:00:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (77, 66, 'midterm', '2026-10-13', '10:30:00', '12:30:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (78, 66, 'final', '2026-12-15', '10:30:00', '12:30:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (79, 67, 'midterm', '2026-10-13', '13:30:00', '15:30:00', 'Lab 2');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (80, 67, 'final', '2026-12-15', '13:30:00', '15:30:00', 'Lab 2');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (81, 68, 'midterm', '2026-10-13', '16:00:00', '18:00:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (82, 68, 'final', '2026-12-15', '16:00:00', '18:00:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (83, 69, 'midterm', '2026-10-12', '08:00:00', '10:00:00', 'AVR');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (84, 69, 'final', '2026-12-14', '08:00:00', '10:00:00', 'AVR');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (85, 70, 'midterm', '2026-10-12', '13:30:00', '15:30:00', 'AVR');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (86, 70, 'final', '2026-12-14', '13:30:00', '15:30:00', 'AVR');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (87, 71, 'midterm', '2026-10-13', '10:30:00', '12:30:00', 'Lab 1');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (88, 71, 'final', '2026-12-15', '10:30:00', '12:30:00', 'Lab 1');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (89, 72, 'midterm', '2026-10-12', '16:00:00', '18:00:00', 'Room 202');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (90, 72, 'final', '2026-12-14', '16:00:00', '18:00:00', 'Room 202');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (91, 73, 'midterm', '2026-10-12', '10:30:00', '12:30:00', 'AVR');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (92, 73, 'final', '2026-12-14', '10:30:00', '12:30:00', 'AVR');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (93, 74, 'midterm', '2026-10-12', '16:00:00', '18:00:00', 'AVR');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (94, 74, 'final', '2026-12-14', '16:00:00', '18:00:00', 'AVR');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (95, 75, 'midterm', '2026-10-13', '08:00:00', '10:00:00', 'Room 201');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (96, 75, 'final', '2026-12-15', '08:00:00', '10:00:00', 'Room 201');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (97, 76, 'midterm', '2026-10-13', '10:30:00', '12:30:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (98, 76, 'final', '2026-12-15', '10:30:00', '12:30:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (99, 77, 'midterm', '2026-10-13', '13:30:00', '15:30:00', 'Lab 1');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (100, 77, 'final', '2026-12-15', '13:30:00', '15:30:00', 'Lab 1');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (101, 78, 'midterm', '2026-10-12', '08:00:00', '10:00:00', 'Lab 2');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (102, 78, 'final', '2026-12-14', '08:00:00', '10:00:00', 'Lab 2');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (103, 79, 'midterm', '2026-10-13', '13:30:00', '15:30:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (104, 79, 'final', '2026-12-15', '13:30:00', '15:30:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (105, 80, 'midterm', '2026-10-13', '16:00:00', '18:00:00', 'Lab 3');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (106, 80, 'final', '2026-12-15', '16:00:00', '18:00:00', 'Lab 3');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (107, 81, 'midterm', '2026-10-14', '08:00:00', '10:00:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (108, 81, 'final', '2026-12-16', '08:00:00', '10:00:00', 'Room 203');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (109, 82, 'midterm', '2026-10-13', '10:30:00', '12:30:00', 'Lab 2');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (110, 82, 'final', '2026-12-15', '10:30:00', '12:30:00', 'Lab 2');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (111, 83, 'midterm', '2026-10-13', '13:30:00', '15:30:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (112, 83, 'final', '2026-12-15', '13:30:00', '15:30:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (113, 84, 'midterm', '2026-10-14', '08:00:00', '10:00:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (114, 84, 'final', '2026-12-16', '08:00:00', '10:00:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (115, 85, 'midterm', '2026-10-14', '10:30:00', '12:30:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (116, 85, 'final', '2026-12-16', '10:30:00', '12:30:00', 'Room 204');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (117, 86, 'midterm', '2026-10-13', '08:00:00', '10:00:00', 'AVR');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (118, 86, 'final', '2026-12-15', '08:00:00', '10:00:00', 'AVR');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (119, 87, 'midterm', '2026-10-13', '16:00:00', '18:00:00', 'Lab 1');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (120, 87, 'final', '2026-12-15', '16:00:00', '18:00:00', 'Lab 1');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (121, 88, 'midterm', '2026-10-12', '13:30:00', '15:30:00', 'Room 202');
INSERT INTO "exam_schedules" ("id", "section_id", "kind", "exam_date", "start_time", "end_time", "room") VALUES (122, 88, 'final', '2026-12-14', '13:30:00', '15:30:00', 'Room 202');

-- Table: enrollments (712 rows)
CREATE TABLE enrollments (
  id          INTEGER PRIMARY KEY AUTOINCREMENT,
  student_id  INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  section_id  INTEGER NOT NULL REFERENCES sections(id) ON DELETE CASCADE,
  status      TEXT    NOT NULL DEFAULT 'enrolled' CHECK (status IN ('enrolled','dropped')),
  grade       TEXT    NULL,                          -- 1.00-5.00, INC, DRP
  enrolled_at TEXT    NOT NULL DEFAULT (datetime('now','localtime')),
  updated_at  TEXT    NULL,
  UNIQUE (student_id, section_id)
);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (127, 35, 9, 'enrolled', NULL, '2026-11-29 13:48:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (128, 35, 10, 'enrolled', NULL, '2026-11-29 13:48:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (129, 35, 12, 'enrolled', NULL, '2026-11-29 13:48:06', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (130, 35, 11, 'enrolled', NULL, '2026-11-29 13:48:07', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (131, 1, 9, 'enrolled', NULL, '2026-11-29 15:18:20', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5922, 3, 1628, 'enrolled', '1.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5923, 3, 1629, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5924, 3, 1630, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5925, 3, 1631, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5926, 3, 1632, 'enrolled', '1.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5927, 3, 1633, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5928, 3, 1634, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5929, 3, 1635, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5930, 3, 1636, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5931, 3, 1637, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5932, 3, 1638, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5933, 3, 1639, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5934, 4, 1628, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5935, 4, 1629, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5936, 4, 1630, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5937, 4, 1631, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5938, 4, 1632, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5939, 4, 1633, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5940, 4, 1634, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5941, 4, 1635, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5942, 4, 1636, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5943, 4, 1637, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5944, 4, 1638, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5945, 4, 1639, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5946, 5, 1628, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5947, 5, 1629, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5948, 5, 1630, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5949, 5, 1631, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5950, 5, 1632, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5951, 5, 1633, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5952, 5, 1634, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5953, 5, 1635, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5954, 5, 1636, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5955, 5, 1637, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5956, 5, 1638, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5957, 5, 1639, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5958, 6, 1629, 'enrolled', '1.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5959, 6, 1640, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5960, 6, 1641, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5961, 6, 1642, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5962, 6, 1632, 'enrolled', '1.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5963, 6, 1633, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5964, 6, 1643, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5965, 6, 1635, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5966, 6, 1636, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5967, 6, 1644, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5968, 6, 1638, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5969, 6, 1639, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5970, 12, 1628, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5971, 12, 1629, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5972, 12, 1630, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5973, 12, 1631, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5974, 12, 1632, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5975, 12, 1633, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5976, 12, 1634, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5977, 12, 1635, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5978, 12, 1636, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5979, 12, 1637, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5980, 12, 1638, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5981, 12, 1639, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5982, 13, 1629, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5983, 13, 1640, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5984, 13, 1645, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5985, 13, 1646, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5986, 13, 1632, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5987, 13, 1633, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5988, 13, 1643, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5989, 13, 1635, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5990, 13, 1636, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5991, 13, 1647, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5992, 13, 1638, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5993, 13, 1639, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5994, 14, 1629, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5995, 14, 1640, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5996, 14, 1648, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5997, 14, 1649, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5998, 14, 1632, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (5999, 14, 1633, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6000, 14, 1643, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6001, 14, 1635, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6002, 14, 1636, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6003, 14, 1650, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6004, 14, 1638, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6005, 14, 1639, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6006, 17, 1628, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6007, 17, 1629, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6008, 17, 1630, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6009, 17, 1631, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6010, 17, 1632, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6011, 17, 1633, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6012, 17, 1634, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6013, 17, 1635, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6014, 17, 1636, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6015, 17, 1637, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6016, 17, 1638, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6017, 17, 1639, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6018, 21, 1651, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6019, 21, 1652, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6020, 21, 1653, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6021, 21, 1654, 'enrolled', '2.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6022, 21, 1655, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6023, 21, 1656, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6024, 21, 1657, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6025, 21, 1658, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6026, 21, 1659, 'enrolled', '2.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6027, 21, 1660, 'enrolled', '2.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6028, 21, 1661, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6029, 21, 1662, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6030, 21, 1663, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6031, 21, 1664, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6032, 21, 1665, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6033, 21, 1666, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6034, 21, 1667, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6035, 21, 1668, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6036, 41, 1669, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6037, 41, 1670, 'enrolled', '2.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6038, 41, 1671, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6039, 41, 1672, 'enrolled', '2.00', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6040, 41, 1673, 'enrolled', '2.00', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6041, 41, 1674, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6042, 41, 1675, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6043, 41, 1676, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6044, 41, 1677, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6045, 41, 1678, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6046, 41, 1679, 'enrolled', '2.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6047, 41, 1680, 'enrolled', '2.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6048, 41, 1681, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6049, 41, 1682, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6050, 41, 1683, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6051, 41, 1684, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6052, 41, 1685, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6053, 41, 1686, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6054, 41, 1687, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6055, 41, 1688, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6056, 41, 1689, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6057, 41, 1690, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6058, 41, 1691, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6059, 41, 1692, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6060, 41, 1693, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6061, 42, 1669, 'enrolled', '1.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6062, 42, 1670, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6063, 42, 1671, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6064, 42, 1672, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6065, 42, 1673, 'enrolled', '1.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6066, 42, 1674, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6067, 42, 1675, 'enrolled', '1.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6068, 42, 1676, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6069, 42, 1677, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6070, 42, 1678, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6071, 42, 1679, 'enrolled', '1.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6072, 42, 1680, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6073, 42, 1681, 'enrolled', '1.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6074, 42, 1682, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6075, 42, 1683, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6076, 42, 1684, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6077, 42, 1685, 'enrolled', '1.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6078, 42, 1686, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6079, 42, 1687, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6080, 42, 1688, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6081, 42, 1689, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6082, 42, 1690, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6083, 42, 1691, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6084, 42, 1692, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6085, 42, 1693, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6086, 43, 1670, 'enrolled', '1.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6087, 43, 1694, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6088, 43, 1695, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6089, 43, 1696, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6090, 43, 1673, 'enrolled', '1.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6091, 43, 1674, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6092, 43, 1697, 'enrolled', '1.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6093, 43, 1676, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6094, 43, 1677, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6095, 43, 1698, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6096, 43, 1679, 'enrolled', '1.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6097, 43, 1680, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6098, 43, 1681, 'enrolled', '1.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6099, 43, 1699, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6100, 43, 1700, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6101, 43, 1701, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6102, 43, 1702, 'enrolled', '1.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6103, 43, 1686, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6104, 43, 1687, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6105, 43, 1688, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6106, 43, 1689, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6107, 43, 1703, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6108, 43, 1704, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6109, 43, 1705, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6110, 43, 1693, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6111, 44, 1706, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6112, 44, 1707, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6113, 44, 1708, 'enrolled', '2.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6114, 44, 1709, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6115, 44, 1710, 'enrolled', '2.00', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6116, 44, 1711, 'enrolled', '2.00', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6117, 44, 1712, 'enrolled', '2.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6118, 44, 1713, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6119, 44, 1714, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6120, 44, 1715, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6121, 44, 1716, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6122, 44, 1717, 'enrolled', '2.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6123, 44, 1718, 'enrolled', '2.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6124, 44, 1719, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6125, 44, 1720, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6126, 44, 1721, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6127, 44, 1722, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6128, 44, 1723, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6129, 44, 1724, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6130, 44, 1725, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6131, 44, 1726, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6132, 44, 1727, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6133, 44, 1728, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6134, 45, 1706, 'enrolled', '1.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6135, 45, 1729, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6136, 45, 1730, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6137, 45, 1731, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6138, 45, 1732, 'enrolled', '1.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6139, 45, 1711, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6140, 45, 1712, 'enrolled', '1.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6141, 45, 1713, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6142, 45, 1714, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6143, 45, 1733, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6144, 45, 1734, 'enrolled', '1.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6145, 45, 1735, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6146, 45, 1718, 'enrolled', '1.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6147, 45, 1719, 'enrolled', '1.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6148, 45, 1736, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6149, 45, 1737, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6150, 45, 1738, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6151, 45, 1739, 'enrolled', '1.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6152, 45, 1724, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6153, 45, 1740, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6154, 45, 1741, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6155, 45, 1742, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6156, 45, 1666, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6157, 46, 1670, 'enrolled', '2.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6158, 46, 1694, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6159, 46, 1743, 'enrolled', '2.00', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6160, 46, 1744, 'enrolled', '2.00', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6161, 46, 1673, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6162, 46, 1674, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6163, 46, 1697, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6164, 46, 1676, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6165, 46, 1677, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6166, 46, 1745, 'enrolled', '2.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6167, 46, 1679, 'enrolled', '2.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6168, 46, 1680, 'enrolled', '2.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6169, 46, 1681, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6170, 46, 1746, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6171, 46, 1747, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6172, 46, 1748, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6173, 46, 1749, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6174, 46, 1686, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6175, 46, 1688, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6176, 46, 1689, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6177, 46, 1750, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6178, 46, 1751, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6179, 46, 1752, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6180, 46, 1693, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6181, 47, 1670, 'enrolled', '1.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6182, 47, 1694, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6183, 47, 1753, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6184, 47, 1754, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6185, 47, 1673, 'enrolled', '1.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6186, 47, 1674, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6187, 47, 1697, 'enrolled', '1.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6188, 47, 1676, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6189, 47, 1677, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6190, 47, 1755, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6191, 47, 1679, 'enrolled', '1.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6192, 47, 1680, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6193, 47, 1681, 'enrolled', '1.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6194, 47, 1746, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6195, 47, 1756, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6196, 47, 1757, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6197, 47, 1758, 'enrolled', '1.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6198, 47, 1686, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6199, 47, 1688, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6200, 47, 1689, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6201, 47, 1759, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6202, 47, 1760, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6203, 47, 1761, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6204, 47, 1693, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6205, 48, 1628, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6206, 48, 1629, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6207, 48, 1630, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6208, 48, 1631, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6209, 48, 1632, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6210, 48, 1633, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6211, 48, 1634, 'enrolled', '5.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6212, 48, 1635, 'enrolled', '5.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6213, 48, 1636, 'enrolled', '5.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6214, 48, 1637, 'enrolled', '5.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6215, 48, 1638, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6216, 48, 1639, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6217, 49, 1629, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6218, 49, 1640, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6219, 49, 1641, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6220, 49, 1642, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6221, 49, 1632, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6222, 49, 1633, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6223, 49, 1643, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6224, 49, 1635, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6225, 49, 1636, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6226, 49, 1644, 'enrolled', 'INC', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6227, 49, 1638, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6228, 49, 1639, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6229, 50, 1629, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6230, 50, 1640, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6231, 50, 1645, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6232, 50, 1646, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6233, 50, 1632, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6234, 50, 1633, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6235, 50, 1643, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6236, 50, 1635, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6237, 50, 1636, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6238, 50, 1647, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6239, 50, 1638, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6240, 50, 1639, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6241, 51, 1629, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6242, 51, 1640, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6243, 51, 1648, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6244, 51, 1649, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6245, 51, 1632, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6246, 51, 1633, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6247, 51, 1643, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6248, 51, 1635, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6249, 51, 1636, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6250, 51, 1650, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6251, 51, 1638, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6252, 51, 1639, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6253, 56, 1706, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6254, 56, 1707, 'enrolled', '2.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6255, 56, 1708, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6256, 56, 1709, 'enrolled', '2.00', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6257, 56, 1710, 'enrolled', '2.00', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6258, 56, 1711, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6259, 56, 1712, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6260, 56, 1713, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6261, 56, 1714, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6262, 56, 1715, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6263, 56, 1716, 'enrolled', '2.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6264, 56, 1717, 'enrolled', '2.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6265, 56, 1718, 'enrolled', '2.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6266, 56, 1719, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6267, 56, 1720, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6268, 56, 1721, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6269, 56, 1722, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6270, 56, 1723, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6271, 56, 1724, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6272, 56, 1725, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6273, 56, 1726, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6274, 56, 1727, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6275, 56, 1728, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6276, 57, 1706, 'enrolled', '1.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6277, 57, 1762, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6278, 57, 1763, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6279, 57, 1764, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6280, 57, 1765, 'enrolled', '1.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6281, 57, 1711, 'enrolled', '1.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6282, 57, 1713, 'enrolled', '1.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6283, 57, 1714, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6284, 57, 1766, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6285, 57, 1767, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6286, 57, 1768, 'enrolled', '1.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6287, 57, 1718, 'enrolled', '1.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6288, 57, 1719, 'enrolled', '1.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6289, 57, 1769, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6290, 57, 1770, 'enrolled', '1.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6291, 57, 1771, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6292, 57, 1772, 'enrolled', '1.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6293, 57, 1773, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6294, 57, 1774, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6295, 57, 1775, 'enrolled', '1.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6296, 57, 1776, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6297, 57, 1666, 'enrolled', '1.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6298, 58, 1670, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6299, 58, 1694, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6300, 58, 1695, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6301, 58, 1696, 'enrolled', '2.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6302, 58, 1673, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6303, 58, 1674, 'enrolled', '2.00', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6304, 58, 1697, 'enrolled', '2.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6305, 58, 1676, 'enrolled', '2.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6306, 58, 1677, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6307, 58, 1698, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6308, 58, 1679, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6309, 58, 1680, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6310, 58, 1681, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6311, 58, 1699, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6312, 58, 1700, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6313, 58, 1701, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6314, 58, 1702, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6315, 58, 1686, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6316, 58, 1687, 'enrolled', '5.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6317, 58, 1688, 'enrolled', '5.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6318, 58, 1689, 'enrolled', '5.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6319, 58, 1703, 'enrolled', '5.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6320, 58, 1704, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6321, 58, 1705, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6322, 58, 1693, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6323, 59, 1706, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6324, 59, 1762, 'enrolled', '2.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6325, 59, 1777, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6326, 59, 1778, 'enrolled', '2.00', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6327, 59, 1779, 'enrolled', '2.00', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6328, 59, 1711, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6329, 59, 1713, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6330, 59, 1714, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6331, 59, 1780, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6332, 59, 1781, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6333, 59, 1782, 'enrolled', '2.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6334, 59, 1718, 'enrolled', '2.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6335, 59, 1719, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6336, 59, 1783, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6337, 59, 1784, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6338, 59, 1785, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6339, 59, 1786, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6340, 59, 1773, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6341, 59, 1787, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6342, 59, 1788, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6343, 59, 1789, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6344, 59, 1666, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6345, 60, 1669, 'enrolled', '2.00', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6346, 60, 1670, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6347, 60, 1671, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6348, 60, 1672, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6349, 60, 1673, 'enrolled', '2.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6350, 60, 1674, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6351, 60, 1675, 'enrolled', '2.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6352, 60, 1676, 'enrolled', '2.50', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6353, 60, 1677, 'enrolled', '2.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6354, 60, 1678, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6355, 60, 1679, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6356, 60, 1680, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6357, 60, 1681, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6358, 60, 1682, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6359, 60, 1683, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6360, 60, 1684, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6361, 60, 1685, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6362, 60, 1686, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6363, 60, 1687, 'enrolled', '5.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6364, 60, 1688, 'enrolled', '5.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6365, 60, 1689, 'enrolled', '5.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6366, 60, 1690, 'enrolled', '5.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6367, 60, 1691, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6368, 60, 1692, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6369, 60, 1693, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6370, 63, 1628, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6371, 63, 1629, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6372, 63, 1630, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6373, 63, 1631, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6374, 63, 1632, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6375, 63, 1633, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6376, 63, 1634, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6377, 63, 1635, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6378, 63, 1636, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6379, 63, 1637, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6380, 63, 1638, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6381, 63, 1639, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6382, 64, 1629, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6383, 64, 1640, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6384, 64, 1648, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6385, 64, 1649, 'enrolled', '2.50', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6386, 64, 1632, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6387, 64, 1633, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6388, 64, 1643, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6389, 64, 1635, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6390, 64, 1636, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6391, 64, 1650, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6392, 64, 1638, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6393, 64, 1639, 'enrolled', '1.75', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6394, 65, 1651, 'enrolled', '2.00', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6395, 65, 1652, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6396, 65, 1653, 'enrolled', '1.75', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6397, 65, 1654, 'enrolled', '2.25', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6398, 65, 1655, 'enrolled', '2.50', '2024-08-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6399, 65, 1656, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6400, 65, 1657, 'enrolled', '2.00', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6401, 65, 1658, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6402, 65, 1659, 'enrolled', '1.75', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6403, 65, 1660, 'enrolled', '2.25', '2025-01-13 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6404, 65, 1661, 'enrolled', '2.25', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6405, 65, 1662, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6406, 65, 1663, 'enrolled', '2.00', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6407, 65, 1664, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6408, 65, 1665, 'enrolled', '1.75', '2025-08-11 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6409, 65, 1666, 'enrolled', '2.50', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6410, 65, 1667, 'enrolled', '2.25', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6411, 65, 1668, 'enrolled', '2.00', '2026-01-12 09:00:00', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6412, 3, 46, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6413, 3, 13, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6414, 3, 14, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6415, 3, 15, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6416, 3, 17, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6417, 3, 48, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6418, 4, 46, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6419, 4, 13, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6420, 4, 14, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6421, 4, 15, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6422, 4, 17, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6423, 4, 48, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6424, 5, 46, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6425, 5, 13, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6426, 5, 14, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6427, 5, 15, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6428, 5, 17, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6429, 5, 48, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6430, 6, 46, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6431, 6, 18, 'enrolled', '1.00', '2026-11-29 17:00:05', '2026-12-02 11:30:05');
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6432, 6, 49, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6433, 6, 50, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6434, 6, 51, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6435, 6, 48, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6436, 7, 9, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6437, 7, 10, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6438, 7, 20, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6439, 7, 45, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6440, 7, 11, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6441, 7, 12, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6442, 8, 28, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6443, 8, 9, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6444, 8, 1, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6445, 8, 8, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6446, 8, 11, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6447, 8, 12, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6448, 9, 28, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6449, 9, 9, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6450, 9, 1, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6451, 9, 8, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6452, 9, 11, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6453, 9, 12, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6454, 10, 9, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6455, 10, 10, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6456, 10, 19, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6457, 10, 44, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6458, 10, 11, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6459, 10, 12, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6460, 11, 9, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6461, 11, 10, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6462, 11, 29, 'enrolled', '3.00', '2026-11-29 17:00:05', '2026-12-01 10:19:44');
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6463, 11, 43, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6464, 11, 11, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6465, 11, 12, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6466, 12, 46, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6467, 12, 13, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6468, 12, 14, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6469, 12, 15, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6470, 12, 17, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6471, 12, 48, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6472, 13, 46, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6473, 13, 47, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6474, 13, 30, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6475, 13, 52, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6476, 13, 53, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6477, 13, 48, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6478, 14, 46, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6479, 14, 47, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6480, 14, 31, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6481, 14, 54, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6482, 14, 55, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6483, 14, 48, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6484, 15, 28, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6485, 15, 9, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6486, 15, 1, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6487, 15, 8, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6488, 15, 11, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6489, 15, 12, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6490, 16, 9, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6491, 16, 10, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6492, 16, 29, 'enrolled', '2.75', '2026-11-29 17:00:05', '2026-12-01 10:19:44');
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6493, 16, 43, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6494, 16, 11, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6495, 16, 12, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6496, 17, 46, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6497, 17, 13, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6498, 17, 14, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6499, 17, 16, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6500, 17, 17, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6501, 17, 48, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6502, 18, 9, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6503, 18, 10, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6504, 18, 19, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6505, 18, 44, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6506, 18, 11, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6507, 18, 12, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6508, 19, 9, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6509, 19, 10, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6510, 19, 20, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6511, 19, 45, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6512, 19, 11, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6513, 19, 12, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6514, 20, 28, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6515, 20, 9, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6516, 20, 1, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6517, 20, 8, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6518, 20, 11, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6519, 20, 12, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6520, 41, 56, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6521, 41, 57, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6522, 41, 58, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6523, 41, 59, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6524, 41, 60, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6525, 42, 56, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6526, 42, 57, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6527, 42, 58, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6528, 42, 59, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6529, 42, 60, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6530, 43, 56, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6531, 43, 61, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6532, 43, 62, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6533, 43, 63, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6534, 43, 64, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6535, 44, 73, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6536, 44, 75, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6537, 44, 76, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6538, 44, 77, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6539, 44, 78, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6540, 45, 73, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6541, 45, 79, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6542, 45, 80, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6543, 45, 81, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6544, 45, 82, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6545, 46, 56, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6546, 46, 65, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6547, 46, 66, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6548, 46, 67, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6549, 46, 68, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6550, 47, 56, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6551, 47, 69, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6552, 47, 70, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6553, 47, 71, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6554, 47, 72, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6555, 48, 46, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6556, 48, 13, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6557, 48, 14, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6558, 48, 15, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6559, 48, 17, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6560, 48, 48, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6561, 49, 46, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6562, 49, 18, 'enrolled', 'INC', '2026-11-29 17:00:05', '2026-12-02 11:30:05');
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6563, 49, 49, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6564, 49, 50, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6565, 49, 51, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6566, 49, 48, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6567, 50, 46, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6568, 50, 47, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6569, 50, 30, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6570, 50, 52, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6571, 50, 53, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6572, 50, 48, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6573, 51, 46, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6574, 51, 47, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6575, 51, 31, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6576, 51, 54, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6577, 51, 55, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6578, 51, 48, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6579, 56, 73, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6580, 56, 75, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6581, 56, 76, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6582, 56, 77, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6583, 56, 78, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6584, 57, 73, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6585, 57, 74, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6586, 57, 83, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6587, 57, 84, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6588, 57, 85, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6589, 58, 56, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6590, 58, 61, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6591, 58, 62, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6592, 58, 63, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6593, 58, 64, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6594, 59, 73, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6595, 59, 74, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6596, 59, 86, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6597, 59, 87, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6598, 59, 88, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6599, 60, 56, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6600, 60, 57, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6601, 60, 58, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6602, 60, 59, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6603, 60, 60, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6604, 63, 46, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6605, 63, 13, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6606, 63, 14, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6607, 63, 16, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6608, 63, 17, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6609, 63, 48, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6610, 64, 46, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6611, 64, 47, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6612, 64, 31, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6613, 64, 54, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6614, 64, 55, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6615, 64, 48, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6616, 4, 1618, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6617, 4, 1611, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6618, 4, 1612, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6619, 4, 1613, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6620, 5, 1618, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6621, 5, 1611, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6622, 5, 1612, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6623, 8, 1601, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6624, 8, 1602, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6625, 8, 1603, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6626, 9, 1601, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6627, 9, 1602, 'enrolled', NULL, '2026-11-29 17:00:05', NULL);
INSERT INTO "enrollments" ("id", "student_id", "section_id", "status", "grade", "enrolled_at", "updated_at") VALUES (6628, 39, 45, 'enrolled', NULL, '2026-12-01 11:33:37', NULL);

-- Table: waitlist (2 rows)
CREATE TABLE waitlist (
        id INTEGER PRIMARY KEY AUTOINCREMENT, section_id INTEGER NOT NULL REFERENCES sections(id) ON DELETE CASCADE,
        student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
        created_at TEXT NOT NULL DEFAULT (datetime('now','localtime')), UNIQUE (section_id, student_id));
INSERT INTO "waitlist" ("id", "section_id", "student_id", "created_at") VALUES (29, 1618, 63, '2026-11-29 17:00:05');
INSERT INTO "waitlist" ("id", "section_id", "student_id", "created_at") VALUES (30, 1618, 48, '2026-11-29 17:00:05');

-- Table: registrations (27 rows)
CREATE TABLE registrations (
        id INTEGER PRIMARY KEY AUTOINCREMENT, student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
        term_id INTEGER NOT NULL REFERENCES terms(id) ON DELETE CASCADE,
        status TEXT NOT NULL DEFAULT 'submitted' CHECK (status IN ('submitted','approved','registered','returned')),
        note TEXT NULL, submitted_at TEXT NOT NULL DEFAULT (datetime('now','localtime')),
        approved_by INTEGER NULL, approved_at TEXT NULL, registered_by INTEGER NULL, registered_at TEXT NULL, cor_no TEXT NULL,
        UNIQUE (student_id, term_id));
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (2, 35, 1, 'registered', NULL, '2026-11-29 14:08:02', NULL, NULL, 3, '2026-11-29 14:22:50', 'COR-20261-000002');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (221, 3, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000221');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (222, 6, 1, 'approved', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', NULL, NULL, NULL);
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (223, 13, 1, 'submitted', NULL, '2026-11-29 17:00:05', NULL, NULL, NULL, NULL, NULL);
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (224, 12, 1, 'returned', 'Please clear your active office hold first before official registration.', '2026-11-29 17:00:05', NULL, NULL, NULL, NULL, NULL);
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (225, 4, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000225');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (226, 5, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000226');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (227, 17, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000227');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (228, 63, 1, 'submitted', NULL, '2026-11-29 17:00:05', NULL, NULL, NULL, NULL, NULL);
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (229, 8, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000229');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (230, 9, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000230');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (231, 15, 1, 'approved', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', NULL, NULL, NULL);
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (232, 10, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000232');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (233, 11, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000233');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (234, 7, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000234');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (235, 14, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000235');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (236, 41, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000236');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (237, 42, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000237');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (238, 43, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000238');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (239, 44, 1, 'approved', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', NULL, NULL, NULL);
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (240, 45, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000240');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (241, 46, 1, 'submitted', NULL, '2026-11-29 17:00:05', NULL, NULL, NULL, NULL, NULL);
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (242, 47, 1, 'returned', 'Please review your class load and re-submit for adviser approval.', '2026-11-29 17:00:05', NULL, NULL, NULL, NULL, NULL);
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (243, 56, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000243');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (244, 57, 1, 'registered', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'COR-20261-000244');
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (245, 4, 4, 'submitted', NULL, '2026-11-29 17:00:05', NULL, NULL, NULL, NULL, NULL);
INSERT INTO "registrations" ("id", "student_id", "term_id", "status", "note", "submitted_at", "approved_by", "approved_at", "registered_by", "registered_at", "cor_no") VALUES (246, 8, 4, 'approved', NULL, '2026-11-29 17:00:05', 16, '2026-11-29 17:00:05', NULL, NULL, NULL);

-- Table: payments (18 rows)
CREATE TABLE payments (
        id INTEGER PRIMARY KEY AUTOINCREMENT, student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
        term_id INTEGER NOT NULL REFERENCES terms(id) ON DELETE CASCADE, amount REAL NOT NULL, or_no TEXT NOT NULL,
        method TEXT NOT NULL DEFAULT 'Cash', note TEXT NULL, received_by INTEGER NULL,
        received_at TEXT NOT NULL DEFAULT (datetime('now','localtime')));
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (154, 3, 1, 13550.0, 'OR-2026-1001', 'GCash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (155, 6, 1, 5420.0, 'OR-2026-1002', 'Cash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (156, 12, 1, 5420.0, 'OR-2026-1003', 'Cash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (157, 4, 1, 13550.0, 'OR-2026-1004', 'Bank transfer', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (158, 5, 1, 13550.0, 'OR-2026-1005', 'Cash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (159, 17, 1, 5420.0, 'OR-2026-1006', 'Cash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (160, 8, 1, 13550.0, 'OR-2026-1007', 'GCash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (161, 9, 1, 5420.0, 'OR-2026-1008', 'Cash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (162, 10, 1, 13550.0, 'OR-2026-1009', 'Cash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (163, 11, 1, 5420.0, 'OR-2026-1010', 'GCash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (164, 7, 1, 13550.0, 'OR-2026-1011', 'Cash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (165, 14, 1, 13550.0, 'OR-2026-1012', 'Cash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (166, 41, 1, 12250.0, 'OR-2026-1013', 'Cash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (167, 42, 1, 4900.0, 'OR-2026-1014', 'Bank transfer', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (168, 43, 1, 12250.0, 'OR-2026-1015', 'Cash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (169, 45, 1, 12250.0, 'OR-2026-1016', 'Cash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (170, 56, 1, 12250.0, 'OR-2026-1017', 'Cash', NULL, 17, '2026-11-29 17:00:05');
INSERT INTO "payments" ("id", "student_id", "term_id", "amount", "or_no", "method", "note", "received_by", "received_at") VALUES (171, 57, 1, 12250.0, 'OR-2026-1018', 'Cash', NULL, 17, '2026-11-29 17:00:05');

-- Table: holds (4 rows)
CREATE TABLE holds (
        id INTEGER PRIMARY KEY AUTOINCREMENT, student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
        office TEXT NOT NULL, reason TEXT NOT NULL, amount REAL NULL,
        created_by INTEGER NULL, created_at TEXT NOT NULL DEFAULT (datetime('now','localtime')),
        cleared_by INTEGER NULL, cleared_at TEXT NULL, clear_note TEXT NULL);
INSERT INTO "holds" ("id", "student_id", "office", "reason", "amount", "created_by", "created_at", "cleared_by", "cleared_at", "clear_note") VALUES (1, 12, 'Guidance', 'Unreturned library books', 50.0, 3, '2026-11-29 14:36:41', NULL, NULL, NULL);
INSERT INTO "holds" ("id", "student_id", "office", "reason", "amount", "created_by", "created_at", "cleared_by", "cleared_at", "clear_note") VALUES (2, 40, 'Accounting', 'Unpaid laboratory fee balance', 1500.0, 12, '2026-11-29 16:10:48', NULL, NULL, NULL);
INSERT INTO "holds" ("id", "student_id", "office", "reason", "amount", "created_by", "created_at", "cleared_by", "cleared_at", "clear_note") VALUES (3, 51, 'Library', 'Overdue reference book', 120.0, 12, '2026-11-29 16:10:48', NULL, NULL, NULL);
INSERT INTO "holds" ("id", "student_id", "office", "reason", "amount", "created_by", "created_at", "cleared_by", "cleared_at", "clear_note") VALUES (4, 50, 'Registrar', 'Missing Form 137 original copy', NULL, 12, '2026-11-29 16:10:48', NULL, NULL, NULL);

-- Table: student_documents (185 rows)
CREATE TABLE student_documents (
        id INTEGER PRIMARY KEY AUTOINCREMENT, student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
        doc_type TEXT NOT NULL, filename TEXT NOT NULL, stored_name TEXT NOT NULL, mime TEXT NOT NULL, size INTEGER NOT NULL,
        status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','verified','rejected')), note TEXT NULL,
        uploaded_at TEXT NOT NULL DEFAULT (datetime('now','localtime')), reviewed_by INTEGER NULL, reviewed_at TEXT NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (1, 35, 'psa', 'PSA.jpg', 'c2ff7b9d7153ccd7f2c360bc7b5927f2.jpg', 'image/jpeg', 211239, 'verified', 'wrong psa', '2026-11-29 13:42:02', 11, '2026-11-29 14:09:57');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (2, 35, 'form138', 'FORM138.jpg', '62dd1d968cbe310b96ce893e3dd40308.jpg', 'image/jpeg', 152589, 'verified', 'wrong form', '2026-11-29 13:42:11', 11, '2026-11-29 14:10:01');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (3, 35, 'good_moral', 'GOODMORAL.png', '2a4c7573b7a5d9f1c0311431c617960e.png', 'image/png', 292365, 'verified', NULL, '2026-11-29 13:44:15', 11, '2026-11-29 13:55:25');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (4, 35, 'photo', '2x2.png', '451dac27770b30c9163673610b644e2e.jpg', 'image/jpeg', 7026, 'verified', NULL, '2026-11-29 13:58:52', 11, '2026-11-29 14:09:53');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (8, 35, 'transfer', 'TOR.png', '036b38d95e56ad8df5179fbe2682fc1a.webp', 'image/webp', 13506, 'verified', NULL, '2026-11-29 13:59:22', 11, '2026-11-29 14:09:54');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (9, 36, 'psa', 'PSA.jpg', '410a1d8b35dab6fb28ec4a921d712597.jpg', 'image/jpeg', 211239, 'pending', NULL, '2026-11-29 14:04:06', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (10, 36, 'form138', 'FORM138.jpg', '90c6fa2b61c6618600c395d374dd0edb.jpg', 'image/jpeg', 152589, 'pending', NULL, '2026-11-29 14:04:06', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (11, 36, 'good_moral', 'GOODMORAL.png', '6bb894b11e31a1f5ba2955f56ffa69d6.png', 'image/png', 292365, 'pending', NULL, '2026-11-29 14:04:06', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (12, 36, 'photo', '2x2.png', 'c02e8b32f37becbcc892c45ba826fdcb.jpg', 'image/jpeg', 7026, 'pending', NULL, '2026-11-29 14:04:06', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (13, 36, 'transfer', 'TOR.png', '99e23fe33aaf99ffe67ec4b44b1cdb01.webp', 'image/webp', 13506, 'pending', NULL, '2026-11-29 14:04:06', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (17, 3, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (18, 3, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (19, 3, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (20, 3, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (21, 4, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (22, 4, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (23, 4, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (24, 4, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (25, 5, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (26, 5, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (27, 5, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (28, 5, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (29, 6, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (30, 6, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (31, 6, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (32, 6, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (33, 7, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (34, 7, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (35, 7, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (36, 7, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (37, 8, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (38, 8, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (39, 8, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (40, 8, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (41, 9, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (42, 9, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (43, 9, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (44, 9, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (45, 10, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (46, 10, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (47, 10, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (48, 10, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (49, 11, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (50, 11, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (51, 11, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (52, 11, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (53, 12, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (54, 12, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (55, 12, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (56, 12, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (57, 13, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (58, 13, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (59, 13, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (60, 13, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (61, 14, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (62, 14, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (63, 14, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (64, 14, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (65, 15, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (66, 15, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (67, 15, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (68, 15, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (69, 16, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (70, 16, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (71, 16, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (72, 16, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (73, 17, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (74, 17, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (75, 17, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (76, 17, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (77, 18, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (78, 18, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (79, 18, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (80, 18, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (81, 19, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (82, 19, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (83, 19, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (84, 19, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (85, 20, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (86, 20, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (87, 20, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (88, 20, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (89, 40, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (90, 40, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (91, 40, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'pending', NULL, '2026-11-29 16:10:48', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (92, 40, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'pending', NULL, '2026-11-29 16:10:48', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (93, 41, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (94, 41, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (95, 41, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (96, 41, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (97, 42, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (98, 42, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (99, 42, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (100, 42, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (101, 43, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (102, 43, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (103, 43, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (104, 43, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (105, 44, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (106, 44, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (107, 44, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (108, 44, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (109, 45, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (110, 45, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (111, 45, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (112, 45, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (113, 46, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (114, 46, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (115, 46, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (116, 46, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (117, 47, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (118, 47, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (119, 47, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (120, 47, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (121, 48, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (122, 48, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (123, 48, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (124, 48, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (125, 49, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (126, 49, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (127, 49, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (128, 49, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (129, 50, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (130, 50, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (131, 50, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (132, 50, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (133, 51, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (134, 51, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (135, 51, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (136, 51, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (137, 52, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'pending', NULL, '2026-11-29 16:10:48', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (138, 52, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'pending', NULL, '2026-11-29 16:10:48', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (139, 52, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'pending', NULL, '2026-11-29 16:10:48', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (140, 52, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'pending', NULL, '2026-11-29 16:10:48', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (141, 53, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'pending', NULL, '2026-11-29 16:10:48', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (142, 53, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'pending', NULL, '2026-11-29 16:10:48', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (143, 53, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'pending', NULL, '2026-11-29 16:10:48', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (144, 53, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'pending', NULL, '2026-11-29 16:10:48', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (145, 54, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (146, 54, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (147, 54, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'rejected', 'Image is blurry — please upload a clearer scan.', '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (148, 54, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'pending', NULL, '2026-11-29 16:10:48', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (149, 55, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (150, 55, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (151, 55, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'rejected', 'Image is blurry — please upload a clearer scan.', '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (152, 55, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'pending', NULL, '2026-11-29 16:10:48', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (153, 56, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (154, 56, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (155, 56, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (156, 56, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (157, 57, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (158, 57, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (159, 57, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (160, 57, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (161, 58, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (162, 58, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (163, 58, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (164, 58, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (165, 59, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (166, 59, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (167, 59, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (168, 59, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (169, 60, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (170, 60, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (171, 60, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (172, 60, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (173, 61, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (174, 61, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (175, 62, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (176, 62, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (177, 62, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'pending', NULL, '2026-11-29 16:10:48', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (178, 62, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'pending', NULL, '2026-11-29 16:10:48', NULL, NULL);
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (179, 63, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (180, 63, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (181, 63, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (182, 63, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (183, 64, 'psa', 'psa.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (184, 64, 'form138', 'form138.pdf', 'sample-doc.pdf', 'application/pdf', 45, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (185, 64, 'good_moral', 'good_moral.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (186, 64, 'photo', 'photo.png', 'sample-doc.png', 'image/png', 78, 'verified', NULL, '2026-11-29 16:10:48', 12, '2026-11-29 16:10:47');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (187, 39, 'photo', 'Untitled100_20251022125707.png', '13b511edb776a77f2ac4bb15a9a83673.png', 'image/png', 298578, 'verified', NULL, '2026-12-01 12:10:00', 11, '2026-12-01 12:13:08');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (188, 39, 'transfer', 'Untitled100_20251022125707.png', '25dcf0c4f2443b2d0a062e077fb37521.png', 'image/png', 298578, 'rejected', 'Doubled picture', '2026-12-01 12:11:14', 11, '2026-12-01 12:12:58');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (189, 39, 'psa', 'Untitled100_20251022125707.png', 'e770614d0a65d543c9eb73039691f176.png', 'image/png', 298578, 'verified', NULL, '2026-12-01 12:11:26', 11, '2026-12-01 12:12:36');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (190, 39, 'form138', 'Untitled100_20251022125707.png', '5f2888480bc6063541e54502d2dd675d.png', 'image/png', 298578, 'verified', NULL, '2026-12-01 12:11:42', 11, '2026-12-01 12:12:33');
INSERT INTO "student_documents" ("id", "student_id", "doc_type", "filename", "stored_name", "mime", "size", "status", "note", "uploaded_at", "reviewed_by", "reviewed_at") VALUES (191, 39, 'good_moral', 'Untitled100_20251022125707.png', 'eb92da105422307cd90a11e27f18fd2a.png', 'image/png', 298578, 'verified', NULL, '2026-12-01 12:11:50', 11, '2026-12-01 12:12:32');

-- Table: profile_requests (6 rows)
CREATE TABLE profile_requests (
        id INTEGER PRIMARY KEY AUTOINCREMENT, student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
        field TEXT NOT NULL, current_value TEXT NULL, new_value TEXT NOT NULL, reason TEXT NULL,
        status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','approved','rejected')),
        created_at TEXT NOT NULL DEFAULT (datetime('now','localtime')), reviewed_by INTEGER NULL, reviewed_at TEXT NULL, review_note TEXT NULL);
INSERT INTO "profile_requests" ("id", "student_id", "field", "current_value", "new_value", "reason", "status", "created_at", "reviewed_by", "reviewed_at", "review_note") VALUES (1, 35, 'first_name', 'Ivan Rey', 'IvanRey', 'may space', 'approved', '2026-11-29 14:26:26', 3, '2026-11-29 14:27:15', NULL);
INSERT INTO "profile_requests" ("id", "student_id", "field", "current_value", "new_value", "reason", "status", "created_at", "reviewed_by", "reviewed_at", "review_note") VALUES (19, 6, 'phone', '09424087520', '09171000411', 'Changed to active mobile number', 'pending', '2026-11-29 17:00:05', NULL, NULL, NULL);
INSERT INTO "profile_requests" ("id", "student_id", "field", "current_value", "new_value", "reason", "status", "created_at", "reviewed_by", "reviewed_at", "review_note") VALUES (20, 13, 'address', '22 Mabini St., Quezon City', '88 Katipunan Ave., Quezon City', 'Moved to new boarding house', 'pending', '2026-11-29 17:00:05', NULL, NULL, NULL);
INSERT INTO "profile_requests" ("id", "student_id", "field", "current_value", "new_value", "reason", "status", "created_at", "reviewed_by", "reviewed_at", "review_note") VALUES (21, 12, 'birthdate', '2006-10-10', '2005-04-18', 'Matches PSA birth certificate', 'pending', '2026-11-29 17:00:05', NULL, NULL, NULL);
INSERT INTO "profile_requests" ("id", "student_id", "field", "current_value", "new_value", "reason", "status", "created_at", "reviewed_by", "reviewed_at", "review_note") VALUES (22, 45, 'phone', '09171003425', '09175550199', 'Updated contact number', 'approved', '2026-11-29 17:00:05', 12, '2026-11-29 17:00:05', 'Verified ID presented');
INSERT INTO "profile_requests" ("id", "student_id", "field", "current_value", "new_value", "reason", "status", "created_at", "reviewed_by", "reviewed_at", "review_note") VALUES (23, 66, 'last_name', 'Busbus', 'BsuBsu', 'Typo in birth certificate', 'rejected', '2026-12-02 11:27:24', 11, '2026-12-02 11:27:43', NULL);

-- Table: verifications (17 rows)
CREATE TABLE verifications (
        id INTEGER PRIMARY KEY AUTOINCREMENT, code TEXT NOT NULL UNIQUE, doc_type TEXT NOT NULL,
        student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE, term_id INTEGER NULL,
        summary TEXT NOT NULL, issued_by INTEGER NULL, issued_at TEXT NOT NULL DEFAULT (datetime('now','localtime')));
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (1, '5UTFU-7P35H', 'COR', 35, 1, 'Certificate of Registration COR-20261-000002 · Ivan Rey Sercoso (2026-00026) · 1st Semester 2026-2027 · 4 classes, 11 units', 30, '2026-11-29 14:24:54');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (136, '65E2Q-ME6SH', 'COR', 3, 1, 'Certificate of Registration COR-20261-000221 · Maria Santos · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (137, '37JRS-TAC9G', 'COR', 4, 1, 'Certificate of Registration COR-20261-000225 · John Dela Cruz · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (138, 'RTEZA-4K6ZK', 'COR', 5, 1, 'Certificate of Registration COR-20261-000226 · Aira Reyes · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (139, 'GDCW9-8GP4M', 'COR', 17, 1, 'Certificate of Registration COR-20261-000227 · Gabriel Mercado · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (140, 'H7XAV-RX8X6', 'COR', 8, 1, 'Certificate of Registration COR-20261-000229 · Lea Mendoza · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (141, 'NN87D-J4L24', 'COR', 9, 1, 'Certificate of Registration COR-20261-000230 · Carlo Bautista · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (142, 'NQVDB-NQD42', 'COR', 10, 1, 'Certificate of Registration COR-20261-000232 · Andrea Villanueva · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (143, 'HLTLS-MYP8V', 'COR', 11, 1, 'Certificate of Registration COR-20261-000233 · Miguel Ramos · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (144, 'CP89V-9VYB6', 'COR', 7, 1, 'Certificate of Registration COR-20261-000234 · Kim Navarro · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (145, '9YVKJ-2LUKS', 'COR', 14, 1, 'Certificate of Registration COR-20261-000235 · Bianca Flores · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (146, 'ZGBQV-WH823', 'COR', 41, 1, 'Certificate of Registration COR-20261-000236 · Mateo Reyes · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (147, 'WTNKU-XFTKM', 'COR', 42, 1, 'Certificate of Registration COR-20261-000237 · Camille Navarro · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (148, 'B9HV8-PKB48', 'COR', 43, 1, 'Certificate of Registration COR-20261-000238 · Enzo Villanueva · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (149, 'F8R23-4K8K6', 'COR', 45, 1, 'Certificate of Registration COR-20261-000240 · Hannah Cruz · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (150, 'NSRNH-MLHP5', 'COR', 56, 1, 'Certificate of Registration COR-20261-000243 · Vincent Castillo · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');
INSERT INTO "verifications" ("id", "code", "doc_type", "student_id", "term_id", "summary", "issued_by", "issued_at") VALUES (151, 'TEEJX-LB5MU', 'COR', 57, 1, 'Certificate of Registration COR-20261-000244 · Nadia Ocampo · 1st Semester 2026-2027', NULL, '2026-11-29 17:00:05');

-- Table: status_history (0 rows)
CREATE TABLE status_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT, student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
        old_status TEXT NULL, new_status TEXT NOT NULL, note TEXT NULL, changed_by INTEGER NULL,
        changed_at TEXT NOT NULL DEFAULT (datetime('now','localtime')));

-- Table: login_attempts (10 rows)
CREATE TABLE login_attempts (
  id           INTEGER PRIMARY KEY AUTOINCREMENT,
  email        TEXT NOT NULL,
  ip           TEXT NOT NULL,
  attempted_at TEXT NOT NULL DEFAULT (datetime('now','localtime'))
);
INSERT INTO "login_attempts" ("id", "email", "ip", "attempted_at") VALUES (11, 'superadmin.demo.@sis.demo', '::1', '2026-11-29 13:53:20');
INSERT INTO "login_attempts" ("id", "email", "ip", "attempted_at") VALUES (13, 'verify', '::1', '2026-11-29 14:25:10');
INSERT INTO "login_attempts" ("id", "email", "ip", "attempted_at") VALUES (14, 'verify', '::1', '2026-11-29 14:25:13');
INSERT INTO "login_attempts" ("id", "email", "ip", "attempted_at") VALUES (15, 'verify', '::1', '2026-11-29 14:25:15');
INSERT INTO "login_attempts" ("id", "email", "ip", "attempted_at") VALUES (16, 'morettiklein39@gmail.com', '::1', '2026-11-29 15:02:32');
INSERT INTO "login_attempts" ("id", "email", "ip", "attempted_at") VALUES (17, 'morettiklein39@gmail.com', '::1', '2026-11-29 15:02:38');
INSERT INTO "login_attempts" ("id", "email", "ip", "attempted_at") VALUES (18, 'morettiklein39@gmail.com', '::1', '2026-11-29 15:02:45');
INSERT INTO "login_attempts" ("id", "email", "ip", "attempted_at") VALUES (19, 'morettiklein39@gmail.com', '::1', '2026-11-29 15:02:55');
INSERT INTO "login_attempts" ("id", "email", "ip", "attempted_at") VALUES (20, 'morettiklein39@gmail.com', '::1', '2026-11-29 15:03:00');
INSERT INTO "login_attempts" ("id", "email", "ip", "attempted_at") VALUES (21, 'beatriztristan91@gmail.com', '::1', '2026-11-29 15:14:19');

-- Table: email_codes (51 rows)
CREATE TABLE email_codes (
        id          INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id     INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
        purpose     TEXT    NOT NULL CHECK (purpose IN ('signup','login')),
        code_hash   TEXT    NOT NULL,
        attempts    INTEGER NOT NULL DEFAULT 0,
        expires_at  TEXT    NOT NULL,
        used_at     TEXT    NULL,
        created_at  TEXT    NOT NULL DEFAULT (datetime('now','localtime'))
    );
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (1, 18, 'signup', '$2y$10$ci4zR9N/f13dTDByCBQKc.DHMzaAUEolTW7B277CzQ/.CiVxNMhkG', 0, '2026-11-29 11:17:00', '2026-11-29 11:07:01', '2026-11-29 11:07:01');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (2, 18, 'login', '$2y$10$/WtycZV/nTnHU5vs0F7G4.xoIyKsx/XWfEXzSaYYi1r3ZkcifBPVG', 1, '2026-11-29 11:17:01', '2026-11-29 11:07:02', '2026-11-29 11:07:02');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (3, 18, 'login', '$2y$10$dFmYWYfC.6BtaHBSz/B/VOEWlMSO9UF3EOEg1jtHaGkAia36mVIVO', 1, '2020-01-01 00:00:00', '2026-11-29 11:07:02', '2026-11-29 11:07:02');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (4, 5, 'login', '$2y$10$cXmLq8DgKPoVBKsr7GxZMecERxxbSW5fJ5lWNolKVuFAP6gF5jxw.', 0, '2026-11-29 11:17:03', '2026-11-29 11:07:03', '2026-11-29 11:07:03');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (5, 19, 'signup', '$2y$10$AhA0l.uhGOtGwRMyk2GPIu2.zXMQcIsH/N50mT97Id0fo.k1S3wlW', 0, '2026-11-29 11:19:08', NULL, '2026-11-29 11:09:08');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (9, 5, 'login', '$2y$10$XCUMweDUDg2y69jh529EN.qdAm/ctgdfrBUL4j9coDokG6KNEZBWu', 1, '2026-11-29 11:20:52', '2026-11-29 11:18:16', '2026-11-29 11:10:52');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (10, 2, 'login', '$2y$10$c3Lj9OZPPwfGCl5j0Tqz5.997LGqlLCntFdodLmgwvEnHfrLONPHC', 1, '2026-11-29 11:21:42', '2026-11-29 11:23:48', '2026-11-29 11:11:42');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (11, 22, 'signup', '$2y$10$zFx3uQipHsM4OLUOnxLRh.Dwl61.351TSXWfaQOTW7zdvenpmO0LC', 0, '2026-11-29 11:27:55', '2026-11-29 11:17:55', '2026-11-29 11:17:55');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (12, 22, 'login', '$2y$10$vwkWXwtUwszwyWJLiHegYO8lwAPy0edySUthYw1C.HirVJyT/T9CC', 0, '2026-11-29 11:27:55', '2026-11-29 11:17:56', '2026-11-29 11:17:56');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (13, 5, 'login', '$2y$10$FN5wzJC2IcPiBjoH4hAB3eD7YGgZrpuywmXkMCCtucn7xkXJdXHva', 0, '2026-11-29 11:28:16', '2026-11-29 11:19:08', '2026-11-29 11:18:16');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (14, 23, 'signup', '$2y$10$pgxLZT8ysdqm0AuXKKbMWOtpxx9HPzltDXzfhgAKdHuDPRlHwyXX6', 0, '2026-11-29 11:28:33', '2026-11-29 11:18:34', '2026-11-29 11:18:34');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (15, 23, 'login', '$2y$10$DzyQ3H9pgW2Hu8e1yQHsqeLAp.ZOTcoRp7Ryt3teRZSeSOvgi0EoG', 0, '2026-11-29 11:28:35', '2026-11-29 11:18:35', '2026-11-29 11:18:35');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (16, 24, 'signup', '$2y$10$Uuu/GViui/JWDtH.baNyU.eWoVNWi9ftHUnW9cM994UA3SdG4QkRi', 0, '2026-11-29 11:28:36', '2026-11-29 11:18:37', '2026-11-29 11:18:36');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (17, 24, 'login', '$2y$10$52To/AP5l6U01k1quc9WjOiQVbosSU1UjpWKLVRs.jPX.xLIWAnPq', 0, '2026-11-29 11:28:37', '2026-11-29 11:18:37', '2026-11-29 11:18:37');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (18, 2, 'login', '$2y$10$q9o4dVjafbYKYap.58s6juqj.3RVMtJqMC9de4yS05qmK/mhhm1SS', 0, '2026-11-29 11:33:48', '2026-11-29 11:53:13', '2026-11-29 11:23:48');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (19, 25, 'signup', '$2y$10$v33TWRW2GWxZ7j8PQ07OAOryB1zf3wfuzntgxYfYwPofZF7WyAPHy', 0, '2026-11-29 11:55:34', '2026-11-29 11:45:34', '2026-11-29 11:45:34');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (20, 25, 'login', '$2y$10$byhtBVDIpclu7sjHhRSHaebtfQbfA7f0rjwTwy.ZeaByJJC8bFqBK', 0, '2026-11-29 11:55:34', '2026-11-29 11:45:35', '2026-11-29 11:45:35');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (21, 26, 'signup', '$2y$10$BCJFmTwtcWC0Jy7PneYcOO.RHqgN5yclB9ilAfr9h8qy5z1u4G5ZG', 0, '2026-11-29 12:01:54', NULL, '2026-11-29 11:51:54');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (22, 2, 'login', '$2y$10$ml8sE305sNUJIiJXc/eYZe9IyXE67iqpVn.fa4fL0z5zwgkqJb.jy', 0, '2026-11-29 12:03:13', '2026-11-29 11:53:32', '2026-11-29 11:53:13');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (23, 27, 'signup', '$2y$10$4KliY3mh3wbFFeeJ6ticH.OOQetfukpq3TyJ65KsmA8viawUXW7Uu', 0, '2026-11-29 12:15:42', '2026-11-29 12:05:45', '2026-11-29 12:05:42');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (24, 28, 'signup', '$2y$10$Br4K4zWuOmkuNSxpFSz9deN5cfhe5u39Zosft7rh.CuhGJlhnwNDi', 0, '2026-11-29 12:16:08', '2026-11-29 12:06:11', '2026-11-29 12:06:08');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (25, 29, 'signup', '$2y$10$KMlD4sdLbpWncSvacDOicu1Tkxv6UxnNowc7GjPjoBvC/zZ1FBqWW', 0, '2026-11-29 12:18:57', NULL, '2026-11-29 12:08:57');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (26, 2, 'login', '$2y$10$3uNxtr/UgcElJXL0VWHoJelLjjGKO6UiEbbre0dGzQ43S6f6M4RRm', 0, '2026-11-29 12:56:35', '2026-11-29 12:46:52', '2026-11-29 12:46:35');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (27, 30, 'signup', '$2y$10$yBDYVlbhkGBuO4QNTZ.GpOCMGV.qGIWUY1f3Xk8QUB039YBssBveu', 0, '2026-11-29 13:45:24', '2026-11-29 13:35:49', '2026-11-29 13:35:24');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (28, 5, 'login', '$2y$10$EwxHL28Vt0ilFoR20oSYPeHnmn/j8ZGeY2n2WiuUX6RRAB1dXbE5a', 0, '2026-11-29 13:57:43', '2026-11-29 13:47:43', '2026-11-29 13:47:43');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (29, 30, 'login', '$2y$10$pggLC3XYGnKx2wZIkJr3m.6GZLiOoQtfN8wxYhQgmtDj/Kc5xMD1.', 0, '2026-11-29 14:07:05', '2026-11-29 13:57:21', '2026-11-29 13:57:05');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (30, 31, 'signup', '$2y$10$gOzEhEXyMsuAouxkx5Xp5OFpCL.GA/hgL09Q0qaZD7cLVVts9b8V2', 0, '2026-11-29 14:11:56', '2026-11-29 14:02:35', '2026-11-29 14:01:56');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (31, 2, 'login', '$2y$10$yQ.pKbAHvlrtvBYxp6Bb5O0D2mblXbfwdmfDN1PtAHFqVbhWzaS0C', 0, '2026-11-29 14:13:52', '2026-11-29 14:04:10', '2026-11-29 14:03:52');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (32, 30, 'login', '$2y$10$ZounG99t4eUsKGLcUhNiJ.Yltkvm.gVBTKXsoy6rFo.eAYdWrfJVW', 0, '2026-11-29 14:17:24', '2026-11-29 14:07:36', '2026-11-29 14:07:24');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (33, 30, 'login', '$2y$10$AJ30GTkphglpVQwGZ4l/uODoTHB5ywWT0.5ifKBFsCzcGRWdt7fCS', 0, '2026-11-29 14:20:31', '2026-11-29 14:10:43', '2026-11-29 14:10:31');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (37, 30, 'login', '$2y$10$2pLZcmtscuugYZxJBNn6quVD/UUwpOfdgb/kG/fa9UdmSMc9cwjeO', 0, '2026-11-29 14:34:28', '2026-11-29 14:24:50', '2026-11-29 14:24:28');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (39, 5, 'login', '$2y$10$OvdJR/M9Dw.Z1GivlGXl.e1QZK0PUR7yWo4HRjkOuLs8Ibd9XACY2', 2, '2026-11-29 15:07:49', '2026-11-29 14:59:01', '2026-11-29 14:57:49');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (40, 5, 'login', '$2y$10$.lDUVmimjU9SrOpaovgJceETVzogpgy/FLan01EINrlxNYmHZT1dG', 0, '2026-11-29 15:09:01', '2026-11-29 15:29:54', '2026-11-29 14:59:01');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (41, 30, 'login', '$2y$10$PdVlXaZCtoou8At5DWhoae/CE.huuqFn0Lm8KptIt7eMIH3Trk1Vy', 0, '2026-11-29 15:21:53', '2026-11-29 15:12:11', '2026-11-29 15:11:53');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (42, 30, 'login', '$2y$10$gVQA.JTT5QTFrgpu30NWWujSWtrRrkkwzdbNeHkv465aZlNeLEhre', 0, '2026-11-29 15:22:11', '2026-11-29 15:12:29', '2026-11-29 15:12:11');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (43, 30, 'login', '$2y$10$B.Sf6BpIMq/Rje4Vzwp5tuDxdpd2hLw/Q3DSaA.TnXsoKWpN4i2ti', 0, '2026-11-29 15:22:29', '2026-11-29 15:15:24', '2026-11-29 15:12:29');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (44, 2, 'login', '$2y$10$TqeAit1FNOqlXMG7Cy7nfeO5H1SqF.HoaQPjb4gbebnBFPJhJ/Uq.', 0, '2026-11-29 15:24:13', '2026-11-29 15:15:21', '2026-11-29 15:14:13');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (45, 2, 'login', '$2y$10$ls9qR6hTwRst5PbKVsYkx.csyu8bjKJkjopQ7mhhlUQ0N4qdjjX6G', 0, '2026-11-29 15:25:21', '2026-11-29 15:15:27', '2026-11-29 15:15:21');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (46, 30, 'login', '$2y$10$qabPsucJDeqBeL.dn75XsuRX/GHhCkYfVJMtcO240iEcDz4v6qLBC', 0, '2026-11-29 15:25:24', '2026-11-29 15:16:03', '2026-11-29 15:15:24');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (47, 2, 'login', '$2y$10$sBV7z.Cu6ZZLrHKCBfBfeuEjaXTS8eUdDIzHDWIIAOeETi08mPQte', 0, '2026-11-29 15:25:27', '2026-11-29 15:16:07', '2026-11-29 15:15:27');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (48, 30, 'login', '$2y$10$nG0dhKOH6fd5gp8/oxLeauFH68bXIGHAkDZGfpHqTC9xX/4XPhnT.', 0, '2026-11-29 15:26:03', '2026-11-29 15:16:37', '2026-11-29 15:16:03');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (49, 30, 'login', '$2y$10$XiccPnsmgYwVoS2or08NTuLeEenjTL1oGru/jp94MkP74m8u7MWHC', 0, '2026-11-29 15:26:37', '2026-11-29 15:17:11', '2026-11-29 15:16:37');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (50, 32, 'signup', '$2y$10$mj7fNk68zmJIoVu5O7wiJ.AJZeBUmGnzvKZUkLGPc4j8gpzp6fgkG', 0, '2026-11-29 15:27:38', '2026-11-29 15:18:04', '2026-11-29 15:17:38');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (51, 33, 'signup', '$2y$10$ndK5PnxN4Tx7PJQlSjkxuOhuE2o8a/8B1RF2XLKKAlBFCXWOLZG6.', 0, '2026-11-29 15:28:12', '2026-11-29 15:22:52', '2026-11-29 15:18:12');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (52, 33, 'signup', '$2y$10$inAXPbAoMdGDn4pwWg0r7ehi4JG.qglnE8J33ruzRgtDfC6Q52Zbu', 0, '2026-11-29 15:32:52', NULL, '2026-11-29 15:22:52');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (53, 34, 'signup', '$2y$10$zjXcwGS2d1m4n98.TZ8z3OgE8F2E8obSzYKrG137HR9Oi.vsrZ8ym', 0, '2026-11-29 15:38:24', '2026-11-29 15:28:51', '2026-11-29 15:28:24');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (56, 2, 'login', '$2y$10$4zSd/klQhWwTED0GVutDW.jeHDUbjM04.s4vJI4dTi7kRb673mmti', 0, '2026-11-29 16:11:40', '2026-11-29 16:01:52', '2026-11-29 16:01:41');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (57, 34, 'login', '$2y$10$MgNFTT8Q.6Ooh/eDm0cWm.J5F6RbmzTKbfuAoL5/froSc1CBfXKsm', 0, '2026-12-01 11:37:20', '2026-12-01 11:27:53', '2026-12-01 11:27:20');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (58, 34, 'login', '$2y$10$zIhKRHDPDuktiJexj0h5wOG/DRM46Lp1n9o9jrmvRvpYPbEBBrxKq', 0, '2026-12-01 11:45:31', '2026-12-01 11:35:58', '2026-12-01 11:35:31');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (59, 34, 'login', '$2y$10$z.6ZSMa978UXXhtzkG71KOYOtbcaT39ixwzHIyGgZ4b7VCw1iLPWy', 0, '2026-12-01 12:11:28', '2026-12-01 12:02:40', '2026-12-01 12:01:28');
INSERT INTO "email_codes" ("id", "user_id", "purpose", "code_hash", "attempts", "expires_at", "used_at", "created_at") VALUES (60, 38, 'signup', '$2y$10$.Jq8gl09IyjkeMvO0jpa1.ndBXWIdn48s6oAnwLM8J8twHFl.kQfa', 0, '2026-12-02 11:35:05', '2026-12-02 11:25:44', '2026-12-02 11:25:05');

-- Table: password_resets (1 rows)
CREATE TABLE password_resets (
        id INTEGER PRIMARY KEY AUTOINCREMENT, user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
        token_hash TEXT NOT NULL UNIQUE, expires_at TEXT NOT NULL, used_at TEXT NULL,
        created_at TEXT NOT NULL DEFAULT (datetime('now','localtime')));
INSERT INTO "password_resets" ("id", "user_id", "token_hash", "expires_at", "used_at", "created_at") VALUES (7, 2, '137d07935724c7668c0ddd46b56d48b2b1ac7e6b5b0348bf287bd7d4b1209081', '2026-12-01 11:34:18', NULL, '2026-12-01 10:34:18');

-- Table: mail_outbox (50 rows)
CREATE TABLE mail_outbox (
        id INTEGER PRIMARY KEY AUTOINCREMENT, to_email TEXT NOT NULL, subject TEXT NOT NULL, body TEXT NOT NULL,
        status TEXT NOT NULL DEFAULT 'logged', created_at TEXT NOT NULL DEFAULT (datetime('now','localtime')));
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (1, 'chair.bsit@sis.demo', 'Registration to approve: Maria Santos', 'Hi Dr. Villanueva,

Maria Santos (2026-00003) submitted their classes for 1st Semester 2026-2027. Review them in Student Information System under Registrations.

College of Computer Studies', 'logged', '2026-11-28 17:35:22');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (6, 'hackerim871@gmail.com', 'Verify your Student Information System email', 'Hi Jake Hanma,

Enter this 6-digit code to finish creating your student account:

392869

This code expires in 10 minutes and can only be used once.
Your student number is 2026-00023.

If you didn''t request this, ignore this email.

College of Computer Studies', 'logged', '2026-11-29 11:09:08');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (10, 'maria.santos@student.demo', 'Your Student Information System login code', 'Hi Maria Santos,

Enter this 6-digit code to finish logging in:

779753

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'logged', '2026-11-29 11:10:52');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (11, 'kurtbusbus@gmail.com', 'Your Student Information System login code', 'Hi kurt busbus,

Enter this 6-digit code to finish logging in:

702296

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'logged', '2026-11-29 11:11:42');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (14, 'maria.santos@student.demo', 'Your Student Information System login code', 'Hi Maria Santos,

Enter this 6-digit code to finish logging in:

144028

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'logged', '2026-11-29 11:18:16');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (19, 'kurtbusbus@gmail.com', 'Your Student Information System login code', 'Hi kurt busbus,

Enter this 6-digit code to finish logging in:

189868

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'logged', '2026-11-29 11:23:48');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (23, 'kurtbusbus1+sis@gmail.com', 'Verify your Student Information System email', 'Hi Test Mailer,

Enter this 6-digit code to finish creating your student account:

315540

This code expires in 10 minutes and can only be used once.
Your student number is 2026-00024.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 11:51:59');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (24, 'kurtbusbus@gmail.com', 'Your Student Information System login code', 'Hi kurt busbus,

Enter this 6-digit code to finish logging in:

733961

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 11:53:19');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (27, 'kurtbusbus1+pub@gmail.com', 'Verify your Student Information System email', 'Hi Public Test,

Enter this 6-digit code to finish creating your student account:

038680

This code expires in 10 minutes and can only be used once.
Your student number is 2026-00025.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 12:09:01');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (28, 'kurtbusbus@gmail.com', 'Your Student Information System login code', 'Hi kurt busbus,

Enter this 6-digit code to finish logging in:

317650

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 12:46:38');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (29, 'sercosoivanrey@gmail.com', 'Verify your Student Information System email', 'Hi Ivan Rey Sercoso,

Enter this 6-digit code to finish creating your student account:

717122

This code expires in 10 minutes and can only be used once.
Your student number is 2026-00026.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 13:35:27');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (30, 'maria.santos@student.demo', 'Your Student Information System login code', 'Hi Maria Santos,

Enter this 6-digit code to finish logging in:

824851

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'logged', '2026-11-29 13:47:43');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (31, 'sercosoivanrey@gmail.com', 'Please upload your 2x2 ID photo again', 'Hi Ivan Rey,

The registrar could not accept the file you uploaded: hindi ikaw yan
Upload a new one under My documents.

College of Computer Studies · Student Information System', 'sent', '2026-11-29 13:55:37');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (32, 'sercosoivanrey@gmail.com', 'Your Student Information System login code', 'Hi Ivan Rey Sercoso,

Enter this 6-digit code to finish logging in:

956271

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 13:57:08');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (33, 'imyeowoim@gmail.com', 'Verify your Student Information System email', 'Hi Ivan2 Sercoso2,

Enter this 6-digit code to finish creating your student account:

136001

This code expires in 10 minutes and can only be used once.
Your student number is 2026-00027.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 14:01:59');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (34, 'kurtbusbus@gmail.com', 'Your Student Information System login code', 'Hi kurt busbus,

Enter this 6-digit code to finish logging in:

439563

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 14:03:55');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (35, 'sercosoivanrey@gmail.com', 'Please upload your PSA birth certificate again', 'Hi Ivan Rey,

The registrar could not accept the file you uploaded: wrong psa
Upload a new one under My documents.

College of Computer Studies · Student Information System', 'sent', '2026-11-29 14:06:26');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (36, 'sercosoivanrey@gmail.com', 'Please upload your Form 138 (high school report card) again', 'Hi Ivan Rey,

The registrar could not accept the file you uploaded: wrong form
Upload a new one under My documents.

College of Computer Studies · Student Information System', 'sent', '2026-11-29 14:06:59');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (37, 'sercosoivanrey@gmail.com', 'Your Student Information System login code', 'Hi Ivan Rey Sercoso,

Enter this 6-digit code to finish logging in:

899283

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 14:07:27');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (38, 'sercosoivanrey@gmail.com', 'Your Student Information System login code', 'Hi Ivan Rey Sercoso,

Enter this 6-digit code to finish logging in:

236345

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 14:10:34');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (42, 'sercosoivanrey@gmail.com', 'You are officially enrolled', 'Hi Ivan Rey,

You are officially enrolled for 1st Semester 2026-2027. Your Certificate of Registration number is COR-20261-000002. Print it from the portal under Registration and fees.

College of Computer Studies · Student Information System', 'sent', '2026-11-29 14:22:53');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (44, 'maria.santos@student.demo', 'You are officially enrolled', 'Hi Maria,

You are officially enrolled for 1st Semester 2026-2027. Your Certificate of Registration number is COR-20261-000001. Print it from the portal under Registration and fees.

College of Computer Studies · Student Information System', 'logged', '2026-11-29 14:23:38');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (45, 'sercosoivanrey@gmail.com', 'Your Student Information System login code', 'Hi Ivan Rey Sercoso,

Enter this 6-digit code to finish logging in:

477426

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 14:24:30');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (46, 'sercosoivanrey@gmail.com', 'Your correction request was approved', 'Hi IvanRey,

First name: now "IvanRey".

College of Computer Studies · Student Information System', 'sent', '2026-11-29 14:27:18');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (49, 'sofia.aquino@student.demo', 'A hold was placed on your account (Guidance)', 'Hi Sofia,

The Guidance office placed a hold on your account:

Unreturned library books
Amount: ₱50.00

You can''t enroll until it is cleared. Visit the Guidance office.

College of Computer Studies · Student Information System', 'logged', '2026-11-29 14:36:41');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (50, 'maria.santos@student.demo', 'Your Student Information System login code', 'Hi Maria Santos,

Enter this 6-digit code to finish logging in:

502962

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'logged', '2026-11-29 14:57:49');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (51, 'maria.santos@student.demo', 'Your Student Information System login code', 'Hi Maria Santos,

Enter this 6-digit code to finish logging in:

284530

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'logged', '2026-11-29 14:59:01');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (52, 'sercosoivanrey@gmail.com', 'Your Student Information System login code', 'Hi IvanRey Sercoso,

Enter this 6-digit code to finish logging in:

779754

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 15:11:56');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (53, 'sercosoivanrey@gmail.com', 'Your Student Information System login code', 'Hi IvanRey Sercoso,

Enter this 6-digit code to finish logging in:

760038

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 15:12:14');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (54, 'sercosoivanrey@gmail.com', 'Your Student Information System login code', 'Hi IvanRey Sercoso,

Enter this 6-digit code to finish logging in:

109068

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 15:12:32');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (55, 'kurtbusbus@gmail.com', 'Your Student Information System login code', 'Hi kurt busbus,

Enter this 6-digit code to finish logging in:

773744

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 15:14:16');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (56, 'kurtbusbus@gmail.com', 'Your Student Information System login code', 'Hi kurt busbus,

Enter this 6-digit code to finish logging in:

980988

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 15:15:24');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (57, 'sercosoivanrey@gmail.com', 'Your Student Information System login code', 'Hi IvanRey Sercoso,

Enter this 6-digit code to finish logging in:

683350

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 15:15:27');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (58, 'kurtbusbus@gmail.com', 'Your Student Information System login code', 'Hi kurt busbus,

Enter this 6-digit code to finish logging in:

929199

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 15:15:29');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (59, 'sercosoivanrey@gmail.com', 'Your Student Information System login code', 'Hi IvanRey Sercoso,

Enter this 6-digit code to finish logging in:

715234

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 15:16:06');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (60, 'sercosoivanrey@gmail.com', 'Your Student Information System login code', 'Hi IvanRey Sercoso,

Enter this 6-digit code to finish logging in:

619036

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 15:16:40');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (61, 'beatriztristan91@gmail.com', 'Verify your Student Information System email', 'Hi Tristan Beatriz,

Enter this 6-digit code to finish creating your student account:

679861

This code expires in 10 minutes and can only be used once.
Your student number is 2026-00028.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 15:17:41');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (62, 'haniaalonto01@gmail.com', 'Verify your Student Information System email', 'Hi Hania Alonto,

Enter this 6-digit code to finish creating your student account:

568789

This code expires in 10 minutes and can only be used once.
Your student number is 2026-00029.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 15:18:15');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (63, 'haniaalonto01@gmail.com', 'Verify your Student Information System email', 'Hi Hania Alonto,

Enter this 6-digit code to finish creating your student account:

300940

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 15:22:55');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (64, 'haniaalonto23@gmail.com', 'Verify your Student Information System email', 'Hi Ciel Phantomhive,

Enter this 6-digit code to finish creating your student account:

884662

This code expires in 10 minutes and can only be used once.
Your student number is 2026-00030.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 15:28:27');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (67, 'kurtbusbus@gmail.com', 'Your Student Information System login code', 'Hi kurt busbus,

Enter this 6-digit code to finish logging in:

639687

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-11-29 16:01:43');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (82, 'miguel.ramos@student.demo', 'Final grade posted: CS101', 'Hi Miguel,

Your final grade in CS101 Discrete Structures is posted. See My grades in the portal.

View your grades here:
https://disabilities-kelkoo-metal-gains.trycloudflare.com/3-courses-grades/records.php

College of Computer Studies · Student Information System', 'logged', '2026-12-01 10:20:00');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (83, 'nicole.ramirez@student.demo', 'Final grade posted: CS101', 'Hi Nicole,

Your final grade in CS101 Discrete Structures is posted. See My grades in the portal.

View your grades here:
https://disabilities-kelkoo-metal-gains.trycloudflare.com/3-courses-grades/records.php

College of Computer Studies · Student Information System', 'logged', '2026-12-01 10:20:00');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (84, 'kurtbusbus@gmail.com', 'Reset your Student Information System password', 'Hi kurt busbus,

Someone asked to reset the password for this account. To choose a new password, open this link within one hour:

https://disabilities-kelkoo-metal-gains.trycloudflare.com/1-accounts/reset.php?token=ec19b40b936a60913461408bd43c2d08aeb01a4b0b2412d292ca36e24f0a27df

If you didn''t ask for this, ignore this email. Your password stays the same.

College of Computer Studies', 'sent', '2026-12-01 10:34:21');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (85, 'haniaalonto23@gmail.com', 'Your Student Information System login code', 'Hi Ciel Phantomhive,

Enter this 6-digit code to finish logging in:

199113

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-12-01 11:27:23');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (86, 'haniaalonto23@gmail.com', 'Your Student Information System login code', 'Hi Ciel Phantomhive,

Enter this 6-digit code to finish logging in:

927405

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-12-01 11:35:33');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (87, 'haniaalonto23@gmail.com', 'Your Student Information System login code', 'Hi Ciel Phantomhive,

Enter this 6-digit code to finish logging in:

836419

This code expires in 10 minutes and can only be used once.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-12-01 12:01:30');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (88, 'haniaalonto23@gmail.com', 'Please upload your Honorable dismissal / TOR (transferees only) again', 'Hi Ciel,

The registrar could not accept the file you uploaded: Doubled picture

Upload a new file here:
https://disabilities-kelkoo-metal-gains.trycloudflare.com/2-student-records/documents.php#doc-transfer

College of Computer Studies · Student Information System', 'sent', '2026-12-01 12:13:01');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (89, 'kurtbusbusalt1@gmail.com', 'Verify your Student Information System email', 'Hi Jomer Busbus,

Enter this 6-digit code to finish creating your student account:

155812

This code expires in 10 minutes and can only be used once.
Your student number is 2026-00057.

If you didn''t request this, ignore this email.

College of Computer Studies', 'sent', '2026-12-02 11:25:08');
INSERT INTO "mail_outbox" ("id", "to_email", "subject", "body", "status", "created_at") VALUES (90, 'kurtbusbusalt1@gmail.com', 'Your correction request was not approved', 'Hi Jomer,

Last name: no change.

Review or submit a new request here:
http://localhost:8086/2-student-records/requests.php#req-23

College of Computer Studies · Student Information System', 'sent', '2026-12-02 11:27:46');

-- Table: audit_log (305 rows)
CREATE TABLE audit_log (
        id INTEGER PRIMARY KEY AUTOINCREMENT, user_id INTEGER NULL, user_name TEXT NULL, action TEXT NOT NULL,
        entity TEXT NULL, entity_id INTEGER NULL, details TEXT NULL, ip TEXT NULL,
        created_at TEXT NOT NULL DEFAULT (datetime('now','localtime')));
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (1, 3, 'kurt busbuss', 'login', 'user', 3, NULL, '::1', '2026-11-28 17:25:28');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (2, 3, 'kurt busbuss', 'privacy_consent', 'user', 3, NULL, '::1', '2026-11-28 17:25:32');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (3, 11, 'Rosa Lopez', 'login', 'user', 11, NULL, '::1', '2026-11-28 17:25:43');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (4, 11, 'Rosa Lopez', 'privacy_consent', 'user', 11, NULL, '::1', '2026-11-28 17:25:45');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (5, 3, 'kurt busbuss', 'login', 'user', 3, NULL, '::1', '2026-11-28 17:27:58');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (6, 11, 'Rosa Lopez', 'login', 'user', 11, NULL, '::1', '2026-11-28 17:29:20');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (7, 11, 'Rosa Lopez', 'two_factor_enabled', 'user', 11, NULL, '::1', '2026-11-28 17:32:04');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (8, 5, 'Maria Santos', 'login', 'user', 5, NULL, '::1', '2026-11-28 17:34:48');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (9, 5, 'Maria Santos', 'privacy_consent', 'user', 5, NULL, '::1', '2026-11-28 17:34:57');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (10, 5, 'Maria Santos', 'registration_submitted', 'student', 3, '{"term":"1st Semester 2026-2027"}', '::1', '2026-11-28 17:35:22');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (11, 3, 'kurt busbuss', 'login', 'user', 3, NULL, '::1', '2026-11-29 10:40:39');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (12, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 10:45:17');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (13, 5, 'Maria Santos', 'login', 'user', 5, NULL, '::1', '2026-11-29 10:45:17');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (14, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 10:53:21');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (15, 11, 'Rosa Lopez', 'exam_schedule_saved', 'term', 1, '{"kind":"final","rows":0}', '::1', '2026-11-29 10:59:16');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (17, NULL, 'System', 'email_verified', 'user', 18, NULL, '::1', '2026-11-29 11:07:01');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (18, 18, 'Test Verify', 'login', 'user', 18, '{"email_code":true}', '::1', '2026-11-29 11:07:02');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (19, 5, 'Maria Santos', 'login', 'user', 5, '{"email_code":true}', '::1', '2026-11-29 11:07:03');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (20, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 11:07:04');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (21, NULL, 'System', 'student_signup', 'student', NULL, '{"email":"hackerim871@gmail.com","student_no":"2026-00023"}', '::1', '2026-11-29 11:09:08');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (23, NULL, 'System', 'email_verified', 'user', 20, NULL, '::1', '2026-11-29 11:10:08');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (25, NULL, 'System', 'email_verified', 'user', 21, NULL, '::1', '2026-11-29 11:10:33');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (26, 21, 'Smoke Verify', 'login', 'user', 21, '{"email_code":true}', '::1', '2026-11-29 11:10:34');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (27, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 11:10:36');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (28, 3, 'kurt busbuss', 'login', 'user', 3, NULL, '::1', '2026-11-29 11:11:22');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (29, 3, 'kurt busbuss', 'two_factor_enabled', 'user', 3, NULL, '::1', '2026-11-29 11:11:25');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (31, NULL, 'System', 'email_verified', 'user', 22, NULL, '::1', '2026-11-29 11:17:55');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (32, 22, 'Test Run2', 'login', 'user', 22, '{"email_code":true}', '::1', '2026-11-29 11:17:56');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (33, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 11:17:57');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (35, NULL, 'System', 'email_verified', 'user', 23, NULL, '::1', '2026-11-29 11:18:34');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (36, 23, 'Test Run1', 'login', 'user', 23, '{"email_code":true}', '::1', '2026-11-29 11:18:35');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (38, NULL, 'System', 'email_verified', 'user', 24, NULL, '::1', '2026-11-29 11:18:37');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (39, 24, 'Test Run2', 'login', 'user', 24, '{"email_code":true}', '::1', '2026-11-29 11:18:37');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (40, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 11:18:38');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (41, 5, 'Maria Santos', 'login', 'user', 5, '{"email_code":true}', '::1', '2026-11-29 11:19:08');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (43, NULL, 'System', 'email_verified', 'user', 25, NULL, '::1', '2026-11-29 11:45:34');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (44, 25, 'Test AppsScript', 'login', 'user', 25, '{"email_code":true}', '::1', '2026-11-29 11:45:35');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (45, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 11:45:36');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (46, NULL, 'System', 'student_signup', 'student', NULL, '{"email":"kurtbusbus1+sis@gmail.com","student_no":"2026-00024"}', '::1', '2026-11-29 11:51:54');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (47, 2, 'kurt busbus', 'login', 'user', 2, '{"email_code":true}', '::1', '2026-11-29 11:53:32');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (48, 2, 'kurt busbus', 'privacy_consent', 'user', 2, NULL, '::1', '2026-11-29 11:53:34');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (50, NULL, 'System', 'email_verified', 'user', 27, NULL, '::1', '2026-11-29 12:05:45');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (51, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 12:05:52');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (53, NULL, 'System', 'email_verified', 'user', 28, NULL, '::1', '2026-11-29 12:06:11');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (54, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 12:06:18');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (55, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 12:08:53');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (56, NULL, 'System', 'student_signup', 'student', NULL, '{"email":"kurtbusbus1+pub@gmail.com","student_no":"2026-00025"}', '::1', '2026-11-29 12:08:57');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (57, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 12:10:08');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (58, 11, 'Rosa Lopez', 'curriculum_created', 'curriculum', 2, '{"name":"BSCS"}', '::1', '2026-11-29 12:12:07');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (59, 11, 'Rosa Lopez', 'logout_everywhere', 'user', 11, NULL, '::1', '2026-11-29 12:12:35');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (60, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 12:13:04');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (61, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 12:42:43');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (62, 11, 'Rosa Lopez', 'logout_everywhere', 'user', 11, NULL, '::1', '2026-11-29 12:45:15');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (63, 3, 'kurt busbuss', 'login', 'user', 3, '{"two_factor":true}', '::1', '2026-11-29 12:45:48');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (64, 2, 'kurt busbus', 'login', 'user', 2, '{"email_code":true}', '::1', '2026-11-29 12:46:52');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (65, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 13:21:21');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (66, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 13:27:16');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (67, 11, 'Rosa Lopez', 'curriculum_assigned', 'curriculum', 2, '{"students":5}', '::1', '2026-11-29 13:28:42');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (68, 11, 'Rosa Lopez', 'curriculum_assigned', 'curriculum', 1, '{"students":0}', '::1', '2026-11-29 13:29:39');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (69, 11, 'Rosa Lopez', 'curriculum_assigned', 'curriculum', 2, '{"students":0}', '::1', '2026-11-29 13:30:33');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (70, 11, 'Rosa Lopez', 'curriculum_assigned', 'curriculum', 2, '{"students":0}', '::1', '2026-11-29 13:32:01');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (71, NULL, 'System', 'student_signup', 'student', NULL, '{"email":"sercosoivanrey@gmail.com","student_no":"2026-00026"}', '::1', '2026-11-29 13:35:24');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (72, NULL, 'System', 'email_verified', 'user', 30, NULL, '::1', '2026-11-29 13:35:49');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (73, 30, 'Ivan Rey Sercoso', 'privacy_consent', 'user', 30, NULL, '::1', '2026-11-29 13:35:56');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (74, 30, 'Ivan Rey Sercoso', 'document_uploaded', 'student', 35, '{"type":"psa"}', '::1', '2026-11-29 13:42:02');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (75, 30, 'Ivan Rey Sercoso', 'document_uploaded', 'student', 35, '{"type":"form138"}', '::1', '2026-11-29 13:42:11');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (76, 30, 'Ivan Rey Sercoso', 'document_uploaded', 'student', 35, '{"type":"good_moral"}', '::1', '2026-11-29 13:44:15');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (77, 30, 'Ivan Rey Sercoso', 'document_uploaded', 'student', 35, '{"type":"photo"}', '::1', '2026-11-29 13:44:34');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (78, 30, 'Ivan Rey Sercoso', 'data_export', 'student', 35, NULL, '::1', '2026-11-29 13:47:33');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (79, 5, 'Maria Santos', 'login', 'user', 5, '{"email_code":true}', '::1', '2026-11-29 13:47:43');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (80, 5, 'Maria Santos', 'document_uploaded', 'student', 3, '{"type":"psa"}', '::1', '2026-11-29 13:47:55');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (81, 5, 'Maria Santos', 'document_uploaded', 'student', 3, '{"type":"form138"}', '::1', '2026-11-29 13:47:55');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (82, 5, 'Maria Santos', 'document_uploaded', 'student', 3, '{"type":"transfer"}', '::1', '2026-11-29 13:47:55');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (83, 30, 'Ivan Rey Sercoso', 'enrolled', 'student', 35, '{"section_id":9}', '::1', '2026-11-29 13:48:00');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (84, 30, 'Ivan Rey Sercoso', 'enrolled', 'student', 35, '{"section_id":10}', '::1', '2026-11-29 13:48:05');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (85, 30, 'Ivan Rey Sercoso', 'enrolled', 'student', 35, '{"section_id":12}', '::1', '2026-11-29 13:48:06');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (86, 30, 'Ivan Rey Sercoso', 'enrolled', 'student', 35, '{"section_id":11}', '::1', '2026-11-29 13:48:07');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (87, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 13:50:37');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (88, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 13:53:54');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (89, 11, 'Rosa Lopez', 'document_viewed', 'student', 35, '{"type":"psa"}', '::1', '2026-11-29 13:54:09');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (90, 11, 'Rosa Lopez', 'document_viewed', 'student', 35, '{"type":"form138"}', '::1', '2026-11-29 13:54:13');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (91, 11, 'Rosa Lopez', 'document_viewed', 'student', 35, '{"type":"good_moral"}', '::1', '2026-11-29 13:54:15');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (92, 11, 'Rosa Lopez', 'document_viewed', 'student', 35, '{"type":"photo"}', '::1', '2026-11-29 13:54:21');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (93, 11, 'Rosa Lopez', 'document_viewed', 'student', 35, '{"type":"psa"}', '::1', '2026-11-29 13:54:25');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (94, 11, 'Rosa Lopez', 'document_viewed', 'student', 35, '{"type":"psa"}', '::1', '2026-11-29 13:54:50');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (95, 11, 'Rosa Lopez', 'document_verified', 'student', 35, '{"type":"psa"}', '::1', '2026-11-29 13:55:21');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (96, 11, 'Rosa Lopez', 'document_verified', 'student', 35, '{"type":"form138"}', '::1', '2026-11-29 13:55:24');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (97, 11, 'Rosa Lopez', 'document_verified', 'student', 35, '{"type":"good_moral"}', '::1', '2026-11-29 13:55:25');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (98, 11, 'Rosa Lopez', 'document_rejected', 'student', 35, '{"type":"photo"}', '::1', '2026-11-29 13:55:34');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (99, 30, 'Ivan Rey Sercoso', 'login', 'user', 30, '{"email_code":true}', '::1', '2026-11-29 13:57:21');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (100, 30, 'Ivan Rey Sercoso', 'document_uploaded', 'student', 35, '{"type":"photo"}', '::1', '2026-11-29 13:58:52');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (101, 30, 'Ivan Rey Sercoso', 'document_uploaded', 'student', 35, '{"type":"transfer"}', '::1', '2026-11-29 13:59:22');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (102, NULL, 'System', 'student_signup', 'student', NULL, '{"email":"imyeowoim@gmail.com","student_no":"2026-00027"}', '::1', '2026-11-29 14:01:56');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (103, NULL, 'System', 'email_verified', 'user', 31, NULL, '::1', '2026-11-29 14:02:35');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (104, 31, 'Ivan2 Sercoso2', 'privacy_consent', 'user', 31, NULL, '::1', '2026-11-29 14:02:37');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (105, 31, 'Ivan2 Sercoso2', 'document_uploaded', 'student', 36, '{"type":"psa"}', '::1', '2026-11-29 14:04:06');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (106, 31, 'Ivan2 Sercoso2', 'document_uploaded', 'student', 36, '{"type":"form138"}', '::1', '2026-11-29 14:04:06');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (107, 31, 'Ivan2 Sercoso2', 'document_uploaded', 'student', 36, '{"type":"good_moral"}', '::1', '2026-11-29 14:04:06');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (108, 31, 'Ivan2 Sercoso2', 'document_uploaded', 'student', 36, '{"type":"photo"}', '::1', '2026-11-29 14:04:06');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (109, 31, 'Ivan2 Sercoso2', 'document_uploaded', 'student', 36, '{"type":"transfer"}', '::1', '2026-11-29 14:04:06');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (110, 2, 'kurt busbus', 'login', 'user', 2, '{"email_code":true}', '::1', '2026-11-29 14:04:10');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (111, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 14:04:53');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (112, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 14:05:26');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (113, 11, 'Rosa Lopez', 'document_rejected', 'student', 35, '{"type":"psa"}', '::1', '2026-11-29 14:06:23');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (114, 11, 'Rosa Lopez', 'document_rejected', 'student', 35, '{"type":"form138"}', '::1', '2026-11-29 14:06:56');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (115, 30, 'Ivan Rey Sercoso', 'login', 'user', 30, '{"email_code":true}', '::1', '2026-11-29 14:07:36');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (116, 30, 'Ivan Rey Sercoso', 'registration_submitted', 'student', 35, '{"term":"1st Semester 2026-2027"}', '::1', '2026-11-29 14:08:02');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (117, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 14:08:38');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (118, 11, 'Rosa Lopez', 'document_verified', 'student', 35, '{"type":"photo"}', '::1', '2026-11-29 14:09:53');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (119, 11, 'Rosa Lopez', 'document_verified', 'student', 35, '{"type":"transfer"}', '::1', '2026-11-29 14:09:54');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (120, 11, 'Rosa Lopez', 'document_verified', 'student', 35, '{"type":"psa"}', '::1', '2026-11-29 14:09:57');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (121, 11, 'Rosa Lopez', 'document_verified', 'student', 35, '{"type":"form138"}', '::1', '2026-11-29 14:10:01');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (122, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 14:10:16');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (123, 30, 'Ivan Rey Sercoso', 'login', 'user', 30, '{"email_code":true}', '::1', '2026-11-29 14:10:43');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (128, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 14:14:03');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (129, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 14:14:18');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (133, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 14:15:35');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (134, 3, 'kurt busbuss', 'login', 'user', 3, '{"two_factor":true}', '::1', '2026-11-29 14:15:37');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (135, 12, 'Ana Cruz', 'login', 'user', 12, NULL, '::1', '2026-11-29 14:17:58');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (136, 12, 'Ana Cruz', 'privacy_consent', 'user', 12, NULL, '::1', '2026-11-29 14:18:00');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (137, 12, 'Ana Cruz', 'two_factor_enabled', 'user', 12, NULL, '::1', '2026-11-29 14:18:08');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (138, 12, 'Ana Cruz', 'login', 'user', 12, '{"two_factor":true}', '::1', '2026-11-29 14:22:50');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (139, 3, 'kurt busbuss', 'registration_finalized', 'student', 35, '{"cor":"COR-20261-000002"}', '::1', '2026-11-29 14:22:50');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (155, 12, 'Ana Cruz', 'registration_finalized', 'student', 3, '{"cor":"COR-20261-000001"}', '::1', '2026-11-29 14:23:38');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (156, 3, 'kurt busbuss', 'document_viewed', 'student', 36, '{"type":"good_moral"}', '::1', '2026-11-29 14:24:47');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (157, 3, 'kurt busbuss', 'document_viewed', 'student', 36, '{"type":"form138"}', '::1', '2026-11-29 14:24:47');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (158, 3, 'kurt busbuss', 'document_viewed', 'student', 36, '{"type":"photo"}', '::1', '2026-11-29 14:24:47');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (159, 3, 'kurt busbuss', 'document_viewed', 'student', 36, '{"type":"psa"}', '::1', '2026-11-29 14:24:47');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (160, 3, 'kurt busbuss', 'document_viewed', 'student', 36, '{"type":"transfer"}', '::1', '2026-11-29 14:24:47');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (161, 30, 'Ivan Rey Sercoso', 'login', 'user', 30, '{"email_code":true}', '::1', '2026-11-29 14:24:50');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (162, 30, 'Ivan Rey Sercoso', 'correction_requested', 'student', 35, '{"field":"first_name"}', '::1', '2026-11-29 14:26:26');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (163, 3, 'kurt busbuss', 'correction_approved', 'student', 35, '{"field":"first_name","from":"Ivan Rey","to":"IvanRey"}', '::1', '2026-11-29 14:27:15');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (168, 3, 'kurt busbuss', 'hold_placed', 'student', 12, '{"office":"Guidance","reason":"Unreturned library books"}', '::1', '2026-11-29 14:36:41');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (169, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 15:10:28');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (170, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 15:12:47');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (171, 2, 'kurt busbus', 'login', 'user', 2, '{"email_code":true}', '::1', '2026-11-29 15:16:07');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (172, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 15:16:12');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (173, 30, 'IvanRey Sercoso', 'login', 'user', 30, '{"email_code":true}', '::1', '2026-11-29 15:17:11');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (174, NULL, 'System', 'student_signup', 'student', NULL, '{"email":"beatriztristan91@gmail.com","student_no":"2026-00028"}', '::1', '2026-11-29 15:17:38');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (175, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 15:18:03');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (176, NULL, 'System', 'email_verified', 'user', 32, NULL, '::1', '2026-11-29 15:18:04');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (177, NULL, 'System', 'student_signup', 'student', NULL, '{"email":"haniaalonto01@gmail.com","student_no":"2026-00029"}', '::1', '2026-11-29 15:18:12');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (178, 32, 'Tristan Beatriz', 'privacy_consent', 'user', 32, NULL, '::1', '2026-11-29 15:18:15');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (179, 2, 'kurt busbus', 'enrolled', 'student', 1, '{"section_id":9}', '::1', '2026-11-29 15:18:20');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (180, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 15:21:21');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (181, NULL, 'System', 'student_signup', 'student', NULL, '{"email":"haniaalonto23@gmail.com","student_no":"2026-00030"}', '::1', '2026-11-29 15:28:24');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (182, NULL, 'System', 'email_verified', 'user', 34, NULL, '::1', '2026-11-29 15:28:51');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (183, 34, 'Ciel Phantomhive', 'privacy_consent', 'user', 34, NULL, '::1', '2026-11-29 15:28:56');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (188, 11, 'Rosa Lopez', 'logout_everywhere', 'user', 11, NULL, '::1', '2026-11-29 16:01:20');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (189, 2, 'kurt busbus', 'login', 'user', 2, '{"email_code":true}', '::1', '2026-11-29 16:01:52');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (190, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 16:04:27');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (223, 5, 'Maria Santos', 'login', 'user', 5, '{"email_code":true}', '::1', '2026-11-29 16:26:18');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (224, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 16:38:48');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (225, 5, 'Maria Santos', 'login', 'user', 5, '{"email_code":true}', '::1', '2026-11-29 16:40:33');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (226, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 16:42:44');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (227, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 16:55:57');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (228, 12, 'Ana Cruz', 'login', 'user', 12, '{"two_factor":true}', '::1', '2026-11-29 16:55:58');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (229, 16, 'Dr. Villanueva', 'login', 'user', 16, '{"two_factor":true}', '::1', '2026-11-29 16:55:58');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (230, 14, 'Prof. Cruz', 'login', 'user', 14, '{"two_factor":true}', '::1', '2026-11-29 16:55:59');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (231, 17, 'Lorna Dizon', 'login', 'user', 17, '{"two_factor":true}', '::1', '2026-11-29 16:55:59');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (232, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 16:56:08');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (233, 12, 'Ana Cruz', 'login', 'user', 12, '{"two_factor":true}', '::1', '2026-11-29 16:56:09');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (234, 16, 'Dr. Villanueva', 'login', 'user', 16, '{"two_factor":true}', '::1', '2026-11-29 16:56:09');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (235, 14, 'Prof. Cruz', 'login', 'user', 14, '{"two_factor":true}', '::1', '2026-11-29 16:56:09');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (236, 17, 'Lorna Dizon', 'login', 'user', 17, '{"two_factor":true}', '::1', '2026-11-29 16:56:10');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (237, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 16:56:59');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (238, 12, 'Ana Cruz', 'login', 'user', 12, '{"two_factor":true}', '::1', '2026-11-29 16:56:59');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (239, 16, 'Dr. Villanueva', 'login', 'user', 16, '{"two_factor":true}', '::1', '2026-11-29 16:57:00');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (240, 14, 'Prof. Cruz', 'login', 'user', 14, '{"two_factor":true}', '::1', '2026-11-29 16:57:00');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (241, 17, 'Lorna Dizon', 'login', 'user', 17, '{"two_factor":true}', '::1', '2026-11-29 16:57:00');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (242, 5, 'Maria Santos', 'login', 'user', 5, '{"email_code":true}', '::1', '2026-11-29 16:57:01');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (243, 5, 'Maria Santos', 'enrolled', 'student', 3, '{"section_id":855}', '::1', '2026-11-29 16:57:01');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (244, 5, 'Maria Santos', 'dropped', 'student', 3, '{"course":"GE107"}', '::1', '2026-11-29 16:57:01');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (245, 7, 'Paolo Garcia', 'login', 'user', 7, '{"email_code":true}', '::1', '2026-11-29 16:57:01');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (246, 35, 'Sofia Aquino', 'login', 'user', 35, '{"email_code":true}', '::1', '2026-11-29 16:57:01');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (247, 36, 'Rafael Torres', 'login', 'user', 36, '{"email_code":true}', '::1', '2026-11-29 16:57:01');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (248, 37, 'Trisha Lim', 'login', 'user', 37, '{"email_code":true}', '::1', '2026-11-29 16:57:02');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (249, 5, 'Maria Santos', 'login', 'user', 5, '{"email_code":true}', '::1', '2026-11-29 16:57:25');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (250, 12, 'Ana Cruz', 'login', 'user', 12, '{"two_factor":true}', '::1', '2026-11-29 16:57:25');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (251, 14, 'Prof. Cruz', 'login', 'user', 14, '{"two_factor":true}', '::1', '2026-11-29 16:57:25');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (252, 16, 'Dr. Villanueva', 'login', 'user', 16, '{"two_factor":true}', '::1', '2026-11-29 16:57:25');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (253, 7, 'Paolo Garcia', 'login', 'user', 7, '{"email_code":true}', '::1', '2026-11-29 16:57:44');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (254, 35, 'Sofia Aquino', 'login', 'user', 35, '{"email_code":true}', '::1', '2026-11-29 16:57:45');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (255, 36, 'Rafael Torres', 'login', 'user', 36, '{"email_code":true}', '::1', '2026-11-29 16:57:45');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (256, 37, 'Trisha Lim', 'login', 'user', 37, '{"email_code":true}', '::1', '2026-11-29 16:57:45');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (257, 12, 'Ana Cruz', 'login', 'user', 12, '{"two_factor":true}', '::1', '2026-11-29 16:57:45');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (258, 17, 'Lorna Dizon', 'login', 'user', 17, '{"two_factor":true}', '::1', '2026-11-29 16:57:45');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (259, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 16:58:51');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (260, 12, 'Ana Cruz', 'login', 'user', 12, '{"two_factor":true}', '::1', '2026-11-29 16:58:51');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (261, 16, 'Dr. Villanueva', 'login', 'user', 16, '{"two_factor":true}', '::1', '2026-11-29 16:58:52');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (262, 14, 'Prof. Cruz', 'login', 'user', 14, '{"two_factor":true}', '::1', '2026-11-29 16:58:52');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (263, 17, 'Lorna Dizon', 'login', 'user', 17, '{"two_factor":true}', '::1', '2026-11-29 16:58:52');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (264, 5, 'Maria Santos', 'login', 'user', 5, '{"email_code":true}', '::1', '2026-11-29 16:58:52');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (265, 5, 'Maria Santos', 'enrolled', 'student', 3, '{"section_id":1233}', '::1', '2026-11-29 16:58:53');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (266, 5, 'Maria Santos', 'dropped', 'student', 3, '{"course":"GE107"}', '::1', '2026-11-29 16:58:53');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (267, 7, 'Paolo Garcia', 'login', 'user', 7, '{"email_code":true}', '::1', '2026-11-29 16:58:53');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (268, 35, 'Sofia Aquino', 'login', 'user', 35, '{"email_code":true}', '::1', '2026-11-29 16:58:53');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (269, 36, 'Rafael Torres', 'login', 'user', 36, '{"email_code":true}', '::1', '2026-11-29 16:58:53');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (270, 37, 'Trisha Lim', 'login', 'user', 37, '{"email_code":true}', '::1', '2026-11-29 16:58:53');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (271, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 17:00:06');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (272, 12, 'Ana Cruz', 'login', 'user', 12, '{"two_factor":true}', '::1', '2026-11-29 17:00:06');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (273, 16, 'Dr. Villanueva', 'login', 'user', 16, '{"two_factor":true}', '::1', '2026-11-29 17:00:06');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (274, 14, 'Prof. Cruz', 'login', 'user', 14, '{"two_factor":true}', '::1', '2026-11-29 17:00:07');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (275, 17, 'Lorna Dizon', 'login', 'user', 17, '{"two_factor":true}', '::1', '2026-11-29 17:00:07');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (276, 5, 'Maria Santos', 'login', 'user', 5, '{"email_code":true}', '::1', '2026-11-29 17:00:07');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (277, 7, 'Paolo Garcia', 'login', 'user', 7, '{"email_code":true}', '::1', '2026-11-29 17:00:07');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (278, 35, 'Sofia Aquino', 'login', 'user', 35, '{"email_code":true}', '::1', '2026-11-29 17:00:08');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (279, 36, 'Rafael Torres', 'login', 'user', 36, '{"email_code":true}', '::1', '2026-11-29 17:00:08');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (280, 37, 'Trisha Lim', 'login', 'user', 37, '{"email_code":true}', '::1', '2026-11-29 17:00:08');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (281, 11, 'Rosa Lopez', 'document_viewed', 'student', 54, '{"type":"photo"}', '::1', '2026-11-29 17:03:09');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (282, 11, 'Rosa Lopez', 'document_viewed', 'student', 54, '{"type":"psa"}', '::1', '2026-11-29 17:03:09');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (283, 11, 'Rosa Lopez', 'document_viewed', 'student', 54, '{"type":"good_moral"}', '::1', '2026-11-29 17:03:09');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (284, 11, 'Rosa Lopez', 'document_viewed', 'student', 54, '{"type":"photo"}', '::1', '2026-11-29 17:03:12');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (285, 12, 'Ana Cruz', 'login', 'user', 12, '{"two_factor":true}', '::1', '2026-11-29 17:10:14');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (286, 12, 'Ana Cruz', 'login', 'user', 12, '{"two_factor":true}', '::1', '2026-11-29 17:12:44');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (333, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-29 20:25:07');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (334, 11, 'Rosa Lopez', 'document_viewed', 'student', 40, '{"type":"photo"}', '::1', '2026-11-29 20:25:46');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (335, 11, 'Rosa Lopez', 'document_viewed', 'student', 40, '{"type":"good_moral"}', '::1', '2026-11-29 20:25:46');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (336, 11, 'Rosa Lopez', 'document_viewed', 'student', 40, '{"type":"psa"}', '::1', '2026-11-29 20:25:46');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (337, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-11-30 15:18:37');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (338, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-12-01 10:12:19');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (339, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-12-01 10:15:17');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (340, 12, 'Ana Cruz', 'login', 'user', 12, '{"two_factor":true}', '::1', '2026-12-01 10:15:48');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (341, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-12-01 10:17:51');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (342, 11, 'Rosa Lopez', 'document_viewed', 'student', 52, '{"type":"psa"}', '::1', '2026-12-01 10:18:34');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (343, 11, 'Rosa Lopez', 'document_viewed', 'student', 52, '{"type":"photo"}', '::1', '2026-12-01 10:18:34');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (344, 11, 'Rosa Lopez', 'document_viewed', 'student', 52, '{"type":"good_moral"}', '::1', '2026-12-01 10:18:34');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (345, 11, 'Rosa Lopez', 'grade_entered', 'student', 16, '{"course":"CS101 BSCS-1A","from":"—","to":"2.75"}', '::1', '2026-12-01 10:19:44');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (346, 11, 'Rosa Lopez', 'grade_entered', 'student', 11, '{"course":"CS101 BSCS-1A","from":"—","to":"3.00"}', '::1', '2026-12-01 10:19:44');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (347, 11, 'Rosa Lopez', 'grades_submitted', 'section', 29, '{"class":"CS101 BSCS-1A"}', '::1', '2026-12-01 10:19:54');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (348, 11, 'Rosa Lopez', 'grades_approved', 'section', 29, '{"class":"CS101 BSCS-1A"}', '::1', '2026-12-01 10:20:00');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (349, 11, 'Rosa Lopez', 'schedule_unpublished', 'term', 1, NULL, '::1', '2026-12-01 10:21:08');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (350, 11, 'Rosa Lopez', 'schedule_published', 'term', 1, NULL, '::1', '2026-12-01 10:21:10');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (351, NULL, 'System', 'password_reset_requested', 'user', 2, NULL, '::1', '2026-12-01 10:34:21');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (352, 34, 'Ciel Phantomhive', 'login', 'user', 34, '{"email_code":true}', '::1', '2026-12-01 11:27:53');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (353, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-12-01 11:32:08');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (354, 11, 'Rosa Lopez', 'advising_updated', 'student', 39, '{"adviser":14,"curriculum":4,"graduating":false}', '::1', '2026-12-01 11:32:56');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (355, 11, 'Rosa Lopez', 'enrolled_by_registrar', 'student', 39, '{"section_id":45}', '::1', '2026-12-01 11:33:37');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (356, 34, 'Ciel Phantomhive', 'login', 'user', 34, '{"email_code":true}', '::1', '2026-12-01 11:35:58');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (357, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-12-01 11:37:21');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (358, 34, 'Ciel Phantomhive', 'login', 'user', 34, '{"email_code":true}', '::1', '2026-12-01 12:02:40');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (359, 34, 'Ciel Phantomhive', 'document_uploaded', 'student', 39, '{"type":"photo"}', '::1', '2026-12-01 12:10:00');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (360, 34, 'Ciel Phantomhive', 'document_uploaded', 'student', 39, '{"type":"transfer"}', '::1', '2026-12-01 12:11:14');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (361, 34, 'Ciel Phantomhive', 'document_uploaded', 'student', 39, '{"type":"psa"}', '::1', '2026-12-01 12:11:26');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (362, 34, 'Ciel Phantomhive', 'document_uploaded', 'student', 39, '{"type":"form138"}', '::1', '2026-12-01 12:11:42');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (363, 34, 'Ciel Phantomhive', 'document_uploaded', 'student', 39, '{"type":"good_moral"}', '::1', '2026-12-01 12:11:50');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (364, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-12-01 12:12:19');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (365, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"form138"}', '::1', '2026-12-01 12:12:27');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (366, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"transfer"}', '::1', '2026-12-01 12:12:27');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (367, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"psa"}', '::1', '2026-12-01 12:12:27');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (368, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"photo"}', '::1', '2026-12-01 12:12:27');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (369, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"good_moral"}', '::1', '2026-12-01 12:12:27');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (370, 11, 'Rosa Lopez', 'document_verified', 'student', 39, '{"type":"good_moral"}', '::1', '2026-12-01 12:12:32');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (371, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"good_moral"}', '::1', '2026-12-01 12:12:32');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (372, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"psa"}', '::1', '2026-12-01 12:12:32');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (373, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"transfer"}', '::1', '2026-12-01 12:12:32');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (374, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"photo"}', '::1', '2026-12-01 12:12:32');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (375, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"form138"}', '::1', '2026-12-01 12:12:32');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (376, 11, 'Rosa Lopez', 'document_verified', 'student', 39, '{"type":"form138"}', '::1', '2026-12-01 12:12:33');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (377, 11, 'Rosa Lopez', 'document_verified', 'student', 39, '{"type":"form138"}', '::1', '2026-12-01 12:12:33');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (378, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"good_moral"}', '::1', '2026-12-01 12:12:34');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (379, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"photo"}', '::1', '2026-12-01 12:12:34');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (380, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"transfer"}', '::1', '2026-12-01 12:12:34');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (381, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"form138"}', '::1', '2026-12-01 12:12:34');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (382, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"psa"}', '::1', '2026-12-01 12:12:34');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (383, 11, 'Rosa Lopez', 'document_verified', 'student', 39, '{"type":"psa"}', '::1', '2026-12-01 12:12:36');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (384, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"transfer"}', '::1', '2026-12-01 12:12:36');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (385, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"photo"}', '::1', '2026-12-01 12:12:36');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (386, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"good_moral"}', '::1', '2026-12-01 12:12:36');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (387, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"form138"}', '::1', '2026-12-01 12:12:36');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (388, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"psa"}', '::1', '2026-12-01 12:12:36');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (389, 11, 'Rosa Lopez', 'document_rejected', 'student', 39, '{"type":"transfer"}', '::1', '2026-12-01 12:12:58');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (390, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"transfer"}', '::1', '2026-12-01 12:13:02');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (391, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"good_moral"}', '::1', '2026-12-01 12:13:02');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (392, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"psa"}', '::1', '2026-12-01 12:13:02');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (393, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"form138"}', '::1', '2026-12-01 12:13:02');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (394, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"photo"}', '::1', '2026-12-01 12:13:02');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (395, 11, 'Rosa Lopez', 'document_verified', 'student', 39, '{"type":"photo"}', '::1', '2026-12-01 12:13:08');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (396, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"good_moral"}', '::1', '2026-12-01 12:13:09');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (397, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"transfer"}', '::1', '2026-12-01 12:13:09');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (398, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"form138"}', '::1', '2026-12-01 12:13:09');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (399, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"photo"}', '::1', '2026-12-01 12:13:09');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (400, 11, 'Rosa Lopez', 'document_viewed', 'student', 39, '{"type":"psa"}', '::1', '2026-12-01 12:13:09');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (401, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-12-01 21:50:35');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (402, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-12-02 11:21:00');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (403, NULL, 'System', 'student_signup', 'student', NULL, '{"email":"kurtbusbusalt1@gmail.com","student_no":"2026-00057"}', '::1', '2026-12-02 11:25:05');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (404, NULL, 'System', 'email_verified', 'user', 38, NULL, '::1', '2026-12-02 11:25:44');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (405, 38, 'Jomer Busbus', 'privacy_consent', 'user', 38, NULL, '::1', '2026-12-02 11:26:21');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (406, 38, 'Jomer Busbus', 'correction_requested', 'student', 66, '{"field":"last_name"}', '::1', '2026-12-02 11:27:24');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (407, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-12-02 11:27:36');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (408, 11, 'Rosa Lopez', 'correction_rejected', 'student', 66, '{"field":"last_name","from":"Busbus","to":"BsuBsu"}', '::1', '2026-12-02 11:27:43');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (409, 11, 'Rosa Lopez', 'grade_entered', 'student', 6, '{"course":"CS102 BSCS-2A","from":"—","to":"1.00"}', '::1', '2026-12-02 11:30:05');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (410, 11, 'Rosa Lopez', 'grade_entered', 'student', 49, '{"course":"CS102 BSCS-2A","from":"—","to":"INC"}', '::1', '2026-12-02 11:30:05');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (411, 11, 'Rosa Lopez', 'grades_submitted', 'section', 18, '{"class":"CS102 BSCS-2A"}', '::1', '2026-12-02 11:30:05');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (412, 11, 'Rosa Lopez', 'curriculum_created', 'curriculum', 5, '{"name":"BSCS 2027"}', '::1', '2026-12-02 11:31:46');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (413, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-12-02 14:09:42');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (414, 11, 'Rosa Lopez', 'document_viewed', 'student', 54, '{"type":"photo"}', '::1', '2026-12-02 14:13:13');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (415, 11, 'Rosa Lopez', 'document_viewed', 'student', 54, '{"type":"psa"}', '::1', '2026-12-02 14:13:13');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (416, 11, 'Rosa Lopez', 'document_viewed', 'student', 54, '{"type":"good_moral"}', '::1', '2026-12-02 14:13:13');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (417, 11, 'Rosa Lopez', 'document_viewed', 'student', 54, '{"type":"photo"}', '::1', '2026-12-02 14:13:18');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (418, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-12-02 15:17:36');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (419, 11, 'Rosa Lopez', 'document_viewed', 'student', 54, '{"type":"photo"}', '::1', '2026-12-02 15:19:07');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (420, 11, 'Rosa Lopez', 'document_viewed', 'student', 54, '{"type":"psa"}', '::1', '2026-12-02 15:19:07');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (421, 11, 'Rosa Lopez', 'document_viewed', 'student', 54, '{"type":"good_moral"}', '::1', '2026-12-02 15:19:07');
INSERT INTO "audit_log" ("id", "user_id", "user_name", "action", "entity", "entity_id", "details", "ip", "created_at") VALUES (422, 11, 'Rosa Lopez', 'login', 'user', 11, '{"two_factor":true}', '::1', '2026-12-03 11:33:19');

-- Indexes
CREATE INDEX idx_attempts ON login_attempts (email, ip, attempted_at);
CREATE INDEX idx_audit_entity ON audit_log (entity, entity_id);
CREATE INDEX idx_audit_time ON audit_log (created_at);
CREATE INDEX idx_email_codes_user ON email_codes (user_id, purpose, used_at);
CREATE INDEX idx_enr_section ON enrollments (section_id, status);
CREATE INDEX idx_enr_student ON enrollments (student_id, status);
CREATE INDEX idx_holds_student ON holds (student_id, cleared_at);
CREATE INDEX idx_meet ON section_meetings (day, start_time, end_time);
CREATE UNIQUE INDEX idx_payments_or_no ON payments (or_no);
CREATE INDEX idx_sections_term ON sections (term_id);
CREATE INDEX idx_students_user ON students (user_id);

COMMIT;
PRAGMA foreign_keys = ON;
