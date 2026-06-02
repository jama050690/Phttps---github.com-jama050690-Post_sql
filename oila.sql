CREATE DATABASE myfamily;

CREATE TABLE IF NOT EXISTS family (
    id SERIAL PRIMARY KEY,
    username VARCHAR(32) NOT NULL,
    birthday DATE NOT NULL,
    rol VARCHAR(32) NOT NULL,
    gender VARCHAR(32) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO family (username, birthday, rol, gender)
VALUES
('Tolmas Bekchonov', '1970-01-01', 'Ota', 'Erkak'),
('Gulnoza Dilshodova', '1970-01-01', 'Ona', 'Ayol'),
('Sardor Eshchonov', '1992-01-01', 'Uka', 'Erkak'),
('Dilafruz Eshchonova', '1994-01-01', 'Singil', 'Ayol'),
('Jamshiddin Eshchonov', '1994-01-01', 'O''zim', 'Erkak');
