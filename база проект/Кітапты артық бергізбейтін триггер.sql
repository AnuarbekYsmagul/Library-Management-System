CREATE OR REPLACE FUNCTION check_book_availability()
RETURNS TRIGGER AS $$
DECLARE
    total_count INTEGER;
    active_count INTEGER;
BEGIN
    -- Кітаптың жалпы данасын тексеру
    SELECT total_copies
    INTO total_count
    FROM books
    WHERE book_id = NEW.book_id
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Кітап табылмады!';
    END IF;

    -- Қайтарылмаған кітаптарды санау
    SELECT COUNT(*)
    INTO active_count
    FROM loans
    WHERE book_id = NEW.book_id
      AND return_date IS NULL
      AND (TG_OP = 'INSERT' OR loan_id <> NEW.loan_id);

    IF NEW.return_date IS NULL
       AND active_count >= total_count THEN
        RAISE EXCEPTION
        'Бұл кітаптың бос данасы жоқ!';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_check_book_availability
BEFORE INSERT OR UPDATE OF book_id, return_date
ON loans
FOR EACH ROW
EXECUTE FUNCTION check_book_availability();