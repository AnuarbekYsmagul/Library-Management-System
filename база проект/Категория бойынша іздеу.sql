SELECT
    b.title,
    a.full_name AS author,
    c.category_name
FROM books b
JOIN authors a ON b.author_id = a.author_id
JOIN categories c ON b.category_id = c.category_id
WHERE c.category_name = 'Балалар әдебиеті';