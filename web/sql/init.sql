CREATE DATABASE IF NOT EXISTS sports_venue_booking
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE sports_venue_booking;

DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS announcements;
DROP TABLE IF EXISTS venues;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL,
  role ENUM('admin', 'student', 'staff', 'outside') NOT NULL,
  name VARCHAR(50) NOT NULL,
  id_card VARCHAR(30) UNIQUE,
  student_id VARCHAR(30),
  college VARCHAR(100),
  phone VARCHAR(30),
  cancel_count INT NOT NULL DEFAULT 0,
  cancel_month VARCHAR(7),
  balance DECIMAL(10, 2) NOT NULL DEFAULT 1000.00,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE venues (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(80) NOT NULL,
  type ENUM('pingpong', 'badminton', 'basketball', 'volleyball', 'swimming') NOT NULL,
  price DECIMAL(10, 2) NOT NULL,
  capacity INT NOT NULL DEFAULT 1,
  is_open TINYINT(1) NOT NULL DEFAULT 1,
  time_start TIME NOT NULL DEFAULT '08:00:00',
  time_end TIME NOT NULL DEFAULT '22:00:00',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE bookings (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  venue_id INT NOT NULL,
  date DATE NOT NULL,
  time_start TIME NOT NULL,
  time_end TIME NOT NULL,
  people_count INT NOT NULL DEFAULT 1,
  price DECIMAL(10, 2) NOT NULL,
  status ENUM('active', 'cancelled') NOT NULL DEFAULT 'active',
  cancelled_by ENUM('user', 'admin', 'user_deleted'),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_booking_venue_date (venue_id, date, status),
  INDEX idx_booking_user (user_id),
  CONSTRAINT fk_bookings_user FOREIGN KEY (user_id) REFERENCES users(id),
  CONSTRAINT fk_bookings_venue FOREIGN KEY (venue_id) REFERENCES venues(id)
) ENGINE=InnoDB;

CREATE TABLE announcements (
  id INT PRIMARY KEY AUTO_INCREMENT,
  content TEXT NOT NULL,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO users
  (username, password, role, name, id_card, student_id, college, phone, balance)
VALUES
  ('admin', '123456', 'admin', 'Admin', 'admin-id-card', NULL, NULL, '13800000000', 1000.00),
  ('student1', '123456', 'student', 'Student One', '110101200001011234', '2021001', 'Computer College', '13800001111', 1000.00);

INSERT INTO venues (name, type, price, capacity, is_open, time_start, time_end)
VALUES
  ('Pingpong Table 1', 'pingpong', 20.00, 1, 1, '08:00:00', '22:00:00'),
  ('Pingpong Table 2', 'pingpong', 20.00, 1, 1, '08:00:00', '22:00:00'),
  ('Badminton Court 1', 'badminton', 30.00, 1, 1, '08:00:00', '22:00:00'),
  ('Badminton Court 2', 'badminton', 30.00, 1, 1, '08:00:00', '22:00:00'),
  ('Basketball Court', 'basketball', 40.00, 1, 1, '08:00:00', '22:00:00'),
  ('Volleyball Court', 'volleyball', 40.00, 1, 1, '08:00:00', '22:00:00'),
  ('Swimming Pool', 'swimming', 50.00, 50, 1, '08:00:00', '22:00:00');

INSERT INTO announcements (content)
VALUES ('Welcome to the sports venue booking system');
