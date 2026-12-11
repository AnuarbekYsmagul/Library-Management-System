SELECT
    b.book_id,
    b.title,
    a.full_name AS author,
    c.category_name AS category,
    b.publication_year,
    b.total_copies
FROM books b
LEFT JOIN authors a ON b.author_id = a.author_id
LEFT JOIN categories c ON b.category_id = c.category_id
ORDER BY b.book_id;
