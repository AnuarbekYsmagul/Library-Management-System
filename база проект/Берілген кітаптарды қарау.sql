SELECT
    l.loan_id,
    r.full_name AS reader,
    b.title AS book,
    l.loan_date,
    l.due_date,
    l.status
FROM loans l
JOIN readers r ON l.reader_id = r.reader_id
JOIN books b ON l.book_id = b.book_id
WHERE l.status = 'Берілген'
ORDER BY l.due_date;