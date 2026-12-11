-- 4. Оқырмандар
CREATE TABLE readers (
    reader_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(150) UNIQUE,
    address TEXT,
    registration_date DATE DEFAULT CURRENT_DATE
);

-- Оқырмандарды енгізу
INSERT INTO readers
(full_name, phone, email, address)
VALUES
('Айдос Нұрланов', '+77010000001',
 'aidos@mail.kz', 'Орал қаласы'),
('Мадина Ермекова', '+77020000002',
 'madina@mail.kz', 'Атырау қаласы'),
('Данияр Сәрсенов', '+77030000003',
 'daniyar@mail.kz', 'Ақтөбе қаласы'),
('Аружан Болатова', '+77040000004',
 'aruzhan@mail.kz', 'Орал қаласы');