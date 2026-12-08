-- Database: hostal2
CREATE DATABASE IF NOT EXISTS `hostal2` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `hostal2`;

-- Table: admins
CREATE TABLE IF NOT EXISTS `admins` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `username` VARCHAR(50) UNIQUE NOT NULL,
    `password_hash` VARCHAR(255) NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: settings
CREATE TABLE IF NOT EXISTS `settings` (
    `id` INT PRIMARY KEY,
    `hostel_name` VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: rooms
CREATE TABLE IF NOT EXISTS `rooms` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `room_number` VARCHAR(20) UNIQUE NOT NULL,
    `capacity` INT NOT NULL DEFAULT 1,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: students
CREATE TABLE IF NOT EXISTS `students` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `full_name` VARCHAR(100) NOT NULL,
    `phone` VARCHAR(20),
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: assignments
CREATE TABLE IF NOT EXISTS `assignments` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `room_id` INT NOT NULL,
    `student_id` INT NOT NULL,
    `assigned_date` DATE NOT NULL,
    `monthly_rent` DECIMAL(10,2) NOT NULL DEFAULT 0,
    `status` VARCHAR(20) DEFAULT 'active',
    FOREIGN KEY (`room_id`) REFERENCES `rooms`(`id`) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (`student_id`) REFERENCES `students`(`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: rent_payments
CREATE TABLE IF NOT EXISTS `rent_payments` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `room_id` INT NOT NULL,
    `student_id` INT NOT NULL,
    `assignment_id` INT NOT NULL,
    `month_year` VARCHAR(7) NOT NULL,
    `amount_due` DECIMAL(10,2) NOT NULL,
    `extra_amount` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    `extra_note` VARCHAR(100) DEFAULT '',
    `amount_paid` DECIMAL(10,2) NOT NULL DEFAULT 0,
    `paid_date` DATE,
    `status` VARCHAR(20) NOT NULL DEFAULT 'Unpaid',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (`room_id`) REFERENCES `rooms`(`id`) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (`student_id`) REFERENCES `students`(`id`) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (`assignment_id`) REFERENCES `assignments`(`id`) ON DELETE CASCADE ON UPDATE CASCADE,
    KEY `idx_room_id` (`room_id`),
    UNIQUE KEY `unique_assignment_month` (`assignment_id`, `month_year`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seed default settings (Hostel Name: My Hostel)
INSERT INTO `settings` (`id`, `hostel_name`)
VALUES (1, 'My Hostel')
ON DUPLICATE KEY UPDATE `hostel_name` = `hostel_name`;

-- Seed default admin user (Username: admin, Password: admin123)
-- Password hashed using PHP password_hash('admin123', PASSWORD_DEFAULT)
INSERT INTO `admins` (`id`, `username`, `password_hash`)
VALUES (1, 'admin', '$2y$10$fCYpR/WBphxBnpGfjIul5O67.PVlxOg2Cejxpq1tfkuxSk0F95cIe')
ON DUPLICATE KEY UPDATE `password_hash` = VALUES(`password_hash`);
