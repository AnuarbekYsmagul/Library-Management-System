UPDATE loans
SET return_date = CURRENT_DATE,
    status = 'Қайтарылған'
WHERE loan_id = 1;