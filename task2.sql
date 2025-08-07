-- Create a sample table
CREATE TABLE Students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER DEFAULT 18,
    email TEXT,
    course TEXT
);

-- INSERT INTO - adding rows with and without NULL values
INSERT INTO Students (id, name, age, email, course) VALUES (1, 'Arya', 21, 'arya@example.com', 'AI');
INSERT INTO Students (id, name, age, email, course) VALUES (2, 'Rahul', NULL, NULL, 'DS');
INSERT INTO Students (id, name, age, email, course) VALUES (3, 'Priya', 20, 'priya@example.com', NULL);
INSERT INTO Students (id, name) VALUES (4, 'Kunal'); -- will use default age and NULLs

-- UPDATE - updating data
UPDATE Students SET email = 'rahul@example.com' WHERE id = 2;
UPDATE Students SET course = 'ML' WHERE course IS NULL;

-- UPDATE multiple rows
UPDATE Students SET age = age + 1 WHERE age IS NOT NULL;

-- DELETE - remove a row
DELETE FROM Students WHERE id = 3;

-- INSERT using SELECT (copy row)
INSERT INTO Students (id, name, age, email, course)
SELECT 5, name, age, email, course FROM Students WHERE id = 1;