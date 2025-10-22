-- Smart Weather Dashboard Database Setup Script
-- Run this script in MySQL to set up the database and user

-- Create database
CREATE DATABASE IF NOT EXISTS weather_app;
USE weather_app;

-- Create user (replace 'your_password' with a secure password)
CREATE USER IF NOT EXISTS 'weather_user'@'localhost' IDENTIFIED BY 'your_password';

-- Grant privileges
GRANT ALL PRIVILEGES ON weather_app.* TO 'weather_user'@'localhost';
FLUSH PRIVILEGES;

-- Create weather_history table
CREATE TABLE IF NOT EXISTS weather_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    city_name VARCHAR(100) NOT NULL,
    temperature FLOAT NOT NULL,
    condition VARCHAR(50) NOT NULL,
    humidity INT NOT NULL,
    datetime TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert some sample data for testing
INSERT INTO weather_history (city_name, temperature, condition, humidity) VALUES
('Chennai', 28.5, 'Sunny', 65),
('Delhi', 25.2, 'Cloudy', 70),
('Mumbai', 30.1, 'Rainy', 85),
('Bangalore', 24.8, 'Partly Cloudy', 60),
('Kolkata', 27.3, 'Foggy', 75);

-- Verify the setup
SELECT 'Database setup completed successfully!' as Status;
SELECT COUNT(*) as 'Sample Records' FROM weather_history;
