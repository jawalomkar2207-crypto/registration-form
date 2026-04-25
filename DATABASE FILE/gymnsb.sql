SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

CREATE DATABASE IF NOT EXISTS gymnsb;
USE gymnsb;

-- =====================
-- ADMIN
-- =====================
CREATE TABLE admin (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL,
  password VARCHAR(255) NOT NULL,
  name VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO admin VALUES
(2, 'admin', 'f2d0ff370380124029c2b807a924156c', 'admin');

-- =====================
-- ANNOUNCEMENTS
-- =====================
CREATE TABLE announcements (
  id INT AUTO_INCREMENT PRIMARY KEY,
  message VARCHAR(255) NOT NULL,
  date DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO announcements VALUES
(7, 'GYM closed for COVID-19.', '2020-03-30'),
(8, 'Opening not fixed yet.', '2020-04-03'),
(9, 'Renovation Going On...', '2020-04-04'),
(10, 'Demo announcement', '2022-06-03');

-- =====================
-- ATTENDANCE
-- =====================
CREATE TABLE attendance (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  curr_date DATE NOT NULL,
  curr_time TIME NOT NULL,
  present TINYINT(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================
-- EQUIPMENT
-- =====================
CREATE TABLE equipment (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50),
  amount INT,
  quantity INT,
  vendor VARCHAR(100),
  description VARCHAR(255),
  address VARCHAR(100),
  contact VARCHAR(15),
  date DATE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO equipment VALUES
(3, 'Treadmill', 909, 4, 'DnS', 'Edited Description', '7 Cedarstone Drive', '8521479633', '2019-03-07'),
(4, 'Vertical Press Machine', 949, 3, 'SS Industries', 'Upper body workout', '7 Cedarstone Drive', '1245558980', '2020-03-19');

-- =====================
-- MEMBERS
-- =====================
CREATE TABLE members (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  fullname VARCHAR(100),
  username VARCHAR(50),
  password VARCHAR(255),
  gender VARCHAR(10),
  dor DATE,
  services VARCHAR(50),
  amount INT,
  paid_date DATE,
  p_year INT,
  plan VARCHAR(50),
  address VARCHAR(255),
  contact VARCHAR(15),
  status VARCHAR(20) DEFAULT 'Active',
  attendance_count INT DEFAULT 0,
  ini_weight INT DEFAULT 0,
  curr_weight INT DEFAULT 0,
  ini_bodytype VARCHAR(50),
  curr_bodytype VARCHAR(50),
  progress_date DATE,
  reminder INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO members VALUES
(6, 'Harry Denn', 'harry', 'hash', 'Male', '2019-12-25', 'Fitness', 165, '2022-06-02', 2021, '3', 'Address', '8545878545', 'Active', 4, 54, 62, 'Slim', 'Buffed', '2020-04-22', 0);

-- =====================
-- RATES
-- =====================
CREATE TABLE rates (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  charge INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO rates VALUES
(1, 'Fitness', 55),
(2, 'Sauna', 35),
(3, 'Cardio', 40);

-- =====================
-- REMINDER
-- =====================
CREATE TABLE reminder (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50),
  message TEXT,
  status VARCHAR(20),
  date DATETIME,
  user_id INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO reminder VALUES
(12, 'staff', 'demo', 'unread', '2020-04-16 22:39:59', 0);

-- =====================
-- STAFFS
-- =====================
CREATE TABLE staffs (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50),
  password VARCHAR(255),
  email VARCHAR(100),
  fullname VARCHAR(100),
  address VARCHAR(255),
  designation VARCHAR(50),
  gender VARCHAR(10),
  contact VARCHAR(15)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO staffs VALUES
(1, 'bruno', 'hash', 'mail@test.com', 'Bruno Den', 'Address', 'Cashier', 'Male', '852028120');

-- =====================
-- TODO
-- =====================
CREATE TABLE todo (
  id INT AUTO_INCREMENT PRIMARY KEY,
  task_status VARCHAR(50),
  task_desc VARCHAR(255),
  user_id INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO todo VALUES
(20, 'In Progress', 'Test Completed', 14);