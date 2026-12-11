SELECT
    r.full_name,
    r.phone,
    b.title,
    l.loan_date,
    l.due_date,
    CURRENT_DATE - l.due_date AS overdue_days
FROM loans l
JOIN readers r ON l.reader_id = r.reader_id
JOIN books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL
AND l.due_date < CURRENT_DATE;