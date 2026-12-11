SELECT
    (SELECT COUNT(*) FROM books) AS book_titles,
    (SELECT COALESCE(SUM(total_copies),0)
     FROM books) AS total_books,
    (SELECT COUNT(*) FROM readers) AS readers,
    (SELECT COUNT(*) FROM loans
     WHERE return_date IS NULL) AS active_loans,
    (SELECT COUNT(*) FROM loans
     WHERE return_date IS NOT NULL) AS returned_books,
    (SELECT COUNT(*) FROM loans
     WHERE return_date IS NULL
       AND due_date < CURRENT_DATE) AS overdue_books;