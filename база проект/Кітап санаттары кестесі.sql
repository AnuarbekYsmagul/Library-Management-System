-- 1. Кітап санаттары
CREATE TABLE categories (
    category_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

-- Кітап санаттарын енгізу
INSERT INTO categories (category_name, description)
VALUES
('Көркем әдебиет', 'Көркем шығармалар'),
('Ғылыми әдебиет', 'Ғылыми кітаптар'),
('Балалар әдебиеті', 'Балаларға арналған кітаптар'),
('Тарих', 'Тарихи кітаптар'),
('Бағдарламалау', 'IT және бағдарламалау кітаптары');