CREATE DATABASE IF NOT EXISTS complaints_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE complaints_db;
CREATE TABLE users (
  id BIGINT PRIMARY KEY AUTO_INCREMENT, name VARCHAR(100) NOT NULL, email VARCHAR(150) NOT NULL UNIQUE,
  password_hash VARCHAR(100) NOT NULL, role ENUM('STUDENT','ADMIN') NOT NULL DEFAULT 'STUDENT', created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE complaints (
  id BIGINT PRIMARY KEY AUTO_INCREMENT, user_id BIGINT NOT NULL,
  category ENUM('Electrical','Fees Issues','Bonafide Certificate','Wi-Fi/Internet','Water Supply','Classroom Maintenance','Washroom Maintenance','Furniture','Others') NOT NULL,
  description TEXT NOT NULL, location VARCHAR(150) NOT NULL,
  status ENUM('Submitted','Under Review','In Progress','Resolved','Closed') NOT NULL DEFAULT 'Submitted', assigned_to VARCHAR(100) NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_complaint_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  INDEX idx_complaints_status (status), INDEX idx_complaints_category (category), INDEX idx_complaints_user (user_id)
);
-- Login: admin@campus.local / Admin@123 (BCrypt hash; change after first demo)
INSERT INTO users (name,email,password_hash,role) VALUES ('Campus Administrator','admin@campus.local','$2a$10$MUSoIGoWRDqZ1lTYBSGgW.ww6PLMJ7.jDVv7Ezksgvcd7E6QmAv/u','ADMIN');
