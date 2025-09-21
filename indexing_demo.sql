-- ==================================================
-- Task 8: Implement Indexing for Query Optimization
-- ==================================================

-- Step 0: Create demo database
DROP DATABASE IF EXISTS indexing_demo;
CREATE DATABASE indexing_demo;
USE indexing_demo;

-- Step 1: Create a sample table (students + marks)
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    class VARCHAR(20),
    age INT
);

CREATE TABLE marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    subject VARCHAR(50),
    score INT,
    exam_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- Step 2: Insert dummy data (large volume for testing performance)
-- (You can insert more rows with a loop/script, here just sample rows shown)
INSERT INTO students (name, class, age) VALUES
('Amit', '10A', 15),
('Rohit', '10A', 16),
('Sneha', '10B', 15),
('Priya', '10B', 16);

INSERT INTO marks (student_id, subject, score, exam_date) VALUES
(1, 'Math', 78, '2025-03-15'),
(1, 'Science', 85, '2025-03-20'),
(2, 'Math', 90, '2025-03-15'),
(3, 'Science', 70, '2025-03-20'),
(4, 'Math', 95, '2025-03-15');

-- ==================================================
-- Step 3: Original (Slow) Query
-- Suppose we want to fetch students with score > 80 in Science
-- ==================================================
EXPLAIN
SELECT s.name, s.class, m.score, m.exam_date
FROM students s
JOIN marks m ON s.student_id = m.student_id
WHERE m.subject = 'Science'
  AND m.score > 80;

-- This will show "ALL" in type (full table scan) → slow on large dataset

-- ==================================================
-- Step 4: Create Indexes for Optimization
-- ==================================================
-- Index on marks(subject, score) since we filter using these
CREATE INDEX idx_subject_score ON marks(subject, score);

-- Index on marks(student_id) to speed up JOIN
CREATE INDEX idx_student_id ON marks(student_id);

-- ==================================================
-- Step 5: Optimized Query with Index Support
-- ==================================================
EXPLAIN
SELECT s.name, s.class, m.score, m.exam_date
FROM students s
JOIN marks m ON s.student_id = m.student_id
WHERE m.subject = 'Science'
  AND m.score > 80;

-- Now the query plan should show "ref" or "range" instead of "ALL"
-- meaning indexes are being used → faster performance

-- ==================================================
-- Step 6: Performance Comparison
-- ==================================================
-- MySQL: Use EXPLAIN to compare rows scanned
-- PostgreSQL: Use EXPLAIN ANALYZE to see execution time