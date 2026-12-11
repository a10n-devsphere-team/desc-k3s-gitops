
#!/bin/bash
set -e

mariadb --protocol=socket -uroot -p"${MARIADB_ROOT_PASSWORD}" <<SQL

CREATE DATABASE IF NOT EXISTS desc_sis CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS moodle CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS wordpress CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'desc_app'@'%' IDENTIFIED BY '${SIS_DB_PASSWORD}';
CREATE USER IF NOT EXISTS 'moodle_user'@'%' IDENTIFIED BY '${MOODLE_DB_PASSWORD}';
CREATE USER IF NOT EXISTS 'wp_user'@'%' IDENTIFIED BY '${WP_DB_PASSWORD}';

ALTER USER 'desc_app'@'%' IDENTIFIED BY '${SIS_DB_PASSWORD}';
ALTER USER 'moodle_user'@'%' IDENTIFIED BY '${MOODLE_DB_PASSWORD}';
ALTER USER 'wp_user'@'%' IDENTIFIED BY '${WP_DB_PASSWORD}';

GRANT ALL PRIVILEGES ON desc_sis.* TO 'desc_app'@'%';
GRANT ALL PRIVILEGES ON moodle.* TO 'moodle_user'@'%';
GRANT ALL PRIVILEGES ON wordpress.* TO 'wp_user'@'%';

FLUSH PRIVILEGES;

USE desc_sis;

CREATE TABLE IF NOT EXISTS trainees (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    roll_no VARCHAR(24) NOT NULL UNIQUE,
    full_name VARCHAR(120) NOT NULL,
    track VARCHAR(100) NOT NULL,
    batch VARCHAR(24) NOT NULL DEFAULT 'Fall-2026',
    status ENUM('Active', 'Completed', 'Withdrawn') NOT NULL DEFAULT 'Active',
    enrolled_on DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO trainees (roll_no, full_name, track, batch, status) VALUES
('DESC-26-001', 'Sample Trainee 01', 'Cloud Native & DevOps', 'Fall-2026', 'Active'),
('DESC-26-002', 'Sample Trainee 02', 'Cloud Native & DevOps', 'Fall-2026', 'Active'),
('DESC-26-003', 'Sample Trainee 03', 'Network Administration', 'Fall-2026', 'Active'),
('DESC-26-004', 'Sample Trainee 04', 'Web Engineering', 'Fall-2026', 'Completed');

SQL
