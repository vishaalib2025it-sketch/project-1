CREATE DATABASE quiz_db;

USE quiz_db;

-- 1. Student table
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(64) NOT NULL
);

-- 2. Questions table
CREATE TABLE questions (
    question_id INT PRIMARY KEY AUTO_INCREMENT,
    question_text VARCHAR(500) NOT NULL,
    option_a VARCHAR(200) NOT NULL,
    option_b VARCHAR(200) NOT NULL,
    option_c VARCHAR(200) NOT NULL,
    option_d VARCHAR(200) NOT NULL,
    correct_answer CHAR(1) NOT NULL
);

-- 3. Results table
CREATE TABLE results (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    score INT NOT NULL,
    total_questions INT NOT NULL,
    quiz_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);
INSERT INTO questions
(question_text, option_a, option_b,
 option_c, option_d, correct_answer)
VALUES

('Which language is used for Android development?',
 'Java', 'HTML', 'CSS', 'SQL', 'A'),

('Which keyword creates an object in Java?',
 'class', 'new', 'static', 'void', 'B'),

('Which database language is used to retrieve data?',
 'HTML', 'CSS', 'SQL', 'Java', 'C'),

('Which symbol ends a Java statement?',
 ':', '.', ';', ',', 'C'),

('Which method is the starting point of a Java program?',
 'start()', 'run()', 'main()', 'execute()', 'C'),

('Which of the following is a loop in Java?',
 'if', 'for', 'switch', 'class', 'B'),

('Which data type stores whole numbers in Java?',
 'int', 'String', 'boolean', 'char', 'A'),

('Which command retrieves data from a MySQL table?',
 'INSERT', 'UPDATE', 'SELECT', 'DELETE', 'C');



SHOW TABLES;

SELECT * FROM questions;

SELECT * FROM students;

SELECT * FROM results;
