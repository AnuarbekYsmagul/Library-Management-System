INSERT INTO loans
(book_id, reader_id, loan_date, due_date, status)
VALUES
(1, 1, CURRENT_DATE,
 CURRENT_DATE + 14, 'Берілген');