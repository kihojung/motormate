CREATE DATABASE IF NOT EXISTS motormate DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'motormate_user'@'localhost' IDENTIFIED BY 'motormate1234';
GRANT ALL PRIVILEGES ON motormate.* TO 'motormate_user'@'localhost';
FLUSH PRIVILEGES;
