CREATE TABLE if NOT EXISTS books(
book_id SERIAL PRIMARY KEY,
title VARCHAR(255),
author VARCHAR(255),
year_published INT,
isAvailable BOOLEAN,
price DECIMAL(10,2),
publication VARCHAR(255)
);
INSERT INTO books(title,author,year_published,isAvailable,price,publication)
VALUES
('The Great Book', 'John Smith', 2005, TRUE, 450.00, 'ABC'),
('1984', 'George Orwell', 1949, TRUE, 299.99, 'XYZ'),
('Modern SQL', 'Joe Celko', 2018, FALSE, 650.00, 'XYZ'),
('Learn Python', 'Mark Lutz', 2015, TRUE, 550.50, 'XYZ'),
('Database Systems', 'Elmasri', 2003, FALSE, 590.00, 'Pearson'),
('Deep Learning', 'Ian Goodfellow', 2016, TRUE, 800.00, 'MIT Press'),
('Clean Code', 'Robert C. Martin', 2008, TRUE, 480.00, 'Prentice Hall'),
('Artificial Intelligence', 'Stuart Russell', 2020, FALSE, 999.00, 'XYZ'),
('Computer Networks', 'Andrew Tanenbaum', 2004, TRUE, 520.00, 'Pearson'),
('Design Patterns', 'Erich Gamma', 1994, FALSE, 300.00, 'Addison-Wesley'),
('Web Dev 101', 'Jane Doe', 2021, TRUE, 399.00, 'XYZ'),
('React in Action', 'Mark Tielens', 2022, TRUE, 620.00, 'XYZ'),
('Machine Learning', 'Tom Mitchell', 1997, FALSE, 580.00, 'McGraw Hill'),
('Intro to Java', 'James Gosling', 2010, TRUE, 275.00, 'Sun'),
('Data Structures', 'Seymour Lipschutz', 2002, FALSE, 495.00, 'XYZ');

SELECT * FROM books WHERE year_published > 2000;

SELECT * FROM books
WHERE price < 599.00
ORDER BY price DESC;

SELECT * FROM books
ORDER BY price DESC
LIMIT 3;

SELECT * FROM books
ORDER BY year_published DESC
OFFSET 2
LIMIT 2;

SELECT * FROM books
WHERE publication = 'XYZ'
ORDER BY title ASC;