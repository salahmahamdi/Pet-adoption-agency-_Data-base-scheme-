-- Create the database
CREATE DATABASE IF NOT EXISTS pet_adoption;
USE pet_adoption;

-- Users table
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    role ENUM('user', 'admin') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Pets table
CREATE TABLE pets (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    type ENUM('dog', 'cat', 'bird', 'other') NOT NULL,
    age INT,
    size ENUM('small', 'medium', 'large') NOT NULL,
    gender ENUM('male', 'female') NOT NULL,
    activity_level ENUM('low', 'moderate', 'high') NOT NULL,
    description TEXT,
    status ENUM('available', 'pending', 'adopted') DEFAULT 'available',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Pet Images table
CREATE TABLE pet_images (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pet_id INT NOT NULL,
    image_url VARCHAR(255) NOT NULL,
    is_primary TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (pet_id) REFERENCES pets(id) ON DELETE CASCADE
);

-- Adoption Applications table
CREATE TABLE adoption_applications (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    pet_id INT NOT NULL,
    status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
    full_name VARCHAR(200) NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    living_situation TEXT,
    existing_pets_details TEXT,
    reason_for_adoption TEXT,
    preferred_date DATE NOT NULL,
    preferred_time TIME NOT NULL,
    meeting_notes TEXT,
    meeting_status ENUM('pending', 'scheduled', 'completed', 'cancelled') DEFAULT 'pending',
    application_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (pet_id) REFERENCES pets(id)
);

-- FAQ table
CREATE TABLE faq (
    id INT PRIMARY KEY AUTO_INCREMENT,
    question TEXT NOT NULL,
    answer TEXT NOT NULL,
    display_order INT DEFAULT 0,
    is_visible TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Statistics table for caching
CREATE TABLE statistics (
    id INT PRIMARY KEY AUTO_INCREMENT,
    total_pets INT DEFAULT 0,
    available_pets INT DEFAULT 0,
    pending_requests INT DEFAULT 0,
    total_adoptions INT DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert sample admin user with password 'admin123'
INSERT INTO users (email, password, first_name, last_name, role)
VALUES ('admin@petadoption.com', '$2y$10$8WkuqYJMoVBcyXQH1QF1GOxqUQk3RFwXWPRTH/JhIxgwS3qKFq2Uy', 'Admin', 'User', 'admin');

-- Insert sample FAQ entries
INSERT INTO faq (question, answer, display_order, is_visible) VALUES
('What is the adoption process?', 'Our adoption process involves selecting a pet, submitting an application, and meeting the pet. Once approved, you can take your new friend home!', 1, 1),
('What are the adoption fees?', 'Adoption fees vary by animal type and age. The fee covers vaccinations, microchipping, and spaying/neutering.', 2, 1),
('Do you offer post-adoption support?', 'Yes! We provide guidance and support even after adoption. Feel free to contact us with any questions.', 3, 1);

-- Initialize statistics
INSERT INTO statistics (total_pets, available_pets, pending_requests, total_adoptions)
VALUES (0, 0, 0, 0); 