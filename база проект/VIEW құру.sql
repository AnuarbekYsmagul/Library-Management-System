CREATE OR REPLACE VIEW book_inventory AS
SELECT
    b.book_id,
    b.title,
    a.full_name AS author,
    c.category_name AS category,
    b.total_copies,
    b.total_copies -
    COUNT(l.loan_id) FILTER (
        WHERE l.return_date IS NULL
    ) AS available_copies
FROM books b
LEFT JOIN authors a
    ON b.author_id = a.author_id
LEFT JOIN categories c
    ON b.category_id = c.category_id
LEFT JOIN loans l
    ON b.book_id = l.book_id
GROUP BY
    b.book_id,
    b.title,
    a.full_name,
    c.category_name,
    b.total_copies;