CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    login VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(30) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE software (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    external_user_id INT NOT NULL,

    FOREIGN KEY (external_user_id)
        REFERENCES users(id)
);

CREATE TABLE reviews (
    id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    software_id INT NOT NULL,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comment VARCHAR(500),

    FOREIGN KEY (user_id)
        REFERENCES users(id),

    FOREIGN KEY (software_id)
        REFERENCES software(id)
);

INSERT INTO users
(full_name, email, login, password, role)
VALUES
('Иванов Иван Иванович', 'ivanov@mail.ru', 'ivanov', 'Pass123', 'admin'),
('Петров Петр Петрович', 'petrov@mail.ru', 'petrov', 'User123', 'user'),
('Сидорова Анна Олеговна', 'sidorova@mail.ru', 'sidorova', 'Anna123', 'user');

INSERT INTO software
(title, description, external_user_id)
VALUES
('Visual Studio Code', 'Редактор исходного кода для разработки программ', 1),
('PostgreSQL', 'Система управления базами данных', 2),
('Figma', 'Онлайн-сервис для дизайна интерфейсов', 3);

INSERT INTO reviews
(user_id, software_id, rating, comment)
VALUES
(1, 2, 5, 'Отличная база данных'),
(2, 1, 4, 'Удобный редактор кода'),
(3, 3, 5, 'Хороший сервис для дизайна');

SELECT * FROM users;

SELECT * FROM software;

SELECT * FROM reviews;
