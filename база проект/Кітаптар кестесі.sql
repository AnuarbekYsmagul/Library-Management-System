-- 3. Кітаптар
CREATE TABLE books (
    book_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    author_id INTEGER REFERENCES authors(author_id),
    category_id INTEGER REFERENCES categories(category_id),
    publication_year INTEGER,
    publisher VARCHAR(150),
    total_copies INTEGER NOT NULL DEFAULT 1
        CHECK (total_copies >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Кітаптарды енгізу
INSERT INTO books
(title, isbn, author_id, category_id,
 publication_year, publisher, total_copies)
VALUES
('Қара сөздер', '978-601-01-0001', 1, 1, 2020, 'Атамұра', 5),
('Абай жолы', '978-601-01-0002', 2, 1, 2019, 'Атамұра', 4),
('Көшпенділер', '978-601-01-0003', 3, 4, 2021, 'Фолиант', 3),
('Менің атым Қожа', '978-601-01-0004', 4, 3, 2022, 'Мектеп', 6),
('Clean Code', '978-0132350884', 5, 5, 2008, 'Prentice Hall', 3),
('1984', '978-0451524935', 6, 1, 1949, 'Signet Classic', 2);