-- 2. Авторлар
CREATE TABLE authors (
    author_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    country VARCHAR(100)
);

-- Авторларды енгізу
INSERT INTO authors (full_name, country)
VALUES
('Абай Құнанбайұлы', 'Қазақстан'),
('Мұхтар Әуезов', 'Қазақстан'),
('Ілияс Есенберлин', 'Қазақстан'),
('Бердібек Соқпақбаев', 'Қазақстан'),
('Robert Martin', 'АҚШ'),
('George Orwell', 'Ұлыбритания');