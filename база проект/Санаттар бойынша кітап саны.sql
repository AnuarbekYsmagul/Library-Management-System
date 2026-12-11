SELECT
    c.category_name,
    COUNT(b.book_id) AS book_titles,
    COALESCE(SUM(b.total_copies), 0) AS total_copies
FROM categories c
LEFT JOIN books b ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_copies DESC;