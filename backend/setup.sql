-- Create janmapatra_submissions table
CREATE TABLE IF NOT EXISTS `janmapatra_submissions` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `ticket_no` VARCHAR(50) UNIQUE NOT NULL,
  `child_name` VARCHAR(255) NOT NULL,
  `gender` VARCHAR(20),
  `dob` DATE,
  `birth_place` VARCHAR(255),
  `father_name` VARCHAR(255),
  `mother_name` VARCHAR(255),
  `caste` VARCHAR(100),
  `religion` VARCHAR(100),
  `phone` VARCHAR(10),
  `email` VARCHAR(255),
  `preferred_date` DATE,
  `submitted_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX (`submitted_at`),
  INDEX (`phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create vivah_submissions table
CREATE TABLE IF NOT EXISTS `vivah_submissions` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `ticket_no` VARCHAR(50) UNIQUE NOT NULL,
  `groom_name` VARCHAR(255) NOT NULL,
  `groom_age` INT,
  `groom_dob` DATE,
  `groom_religion` VARCHAR(100),
  `groom_caste` VARCHAR(100),
  `groom_profession` VARCHAR(255),
  `groom_address` TEXT,
  `groom_father` VARCHAR(255),
  `groom_mother` VARCHAR(255),
  `bride_name` VARCHAR(255) NOT NULL,
  `bride_age` INT,
  `bride_dob` DATE,
  `bride_religion` VARCHAR(100),
  `bride_caste` VARCHAR(100),
  `bride_profession` VARCHAR(255),
  `bride_address` TEXT,
  `bride_father` VARCHAR(255),
  `bride_mother` VARCHAR(255),
  `marriage_date` DATE,
  `marriage_place` VARCHAR(255),
  `marriage_type` VARCHAR(100),
  `witness1` VARCHAR(255),
  `witness2` VARCHAR(255),
  `registrar` VARCHAR(255),
  `phone` VARCHAR(10),
  `email` VARCHAR(255),
  `preferred_date` DATE,
  `submitted_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX (`submitted_at`),
  INDEX (`phone`),
  INDEX (`marriage_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create notices table for site notices (title, content, type, date, optional pdf filename)
CREATE TABLE IF NOT EXISTS `notices` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `title` VARCHAR(255) NOT NULL,
  `content` TEXT,
  `type` VARCHAR(100),
  `date` DATE,
  `pdf_filename` VARCHAR(255),
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create complaints table for citizen complaints/takara submissions
CREATE TABLE IF NOT EXISTS `complaints` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `ticket_no` VARCHAR(50) UNIQUE NOT NULL,
  `name` VARCHAR(255),
  `village` VARCHAR(255),
  `phone` VARCHAR(20),
  `details` TEXT,
  `file_name` VARCHAR(255),
  `file_path` VARCHAR(512),
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX (`created_at`),
  INDEX (`phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;