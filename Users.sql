CREATE TABLE users (
    user_id SERIAL NOT NULL PRIMARY KEY,
    name VARCHAR (48) NOT NULL,
    password VARCHAR (60) NOT NULL
);

CREATE TABLE cashs (
    cash_id SERIAL NOT NULL PRIMARY KEY,
    amount DECIMAL (16,2) NOT NULL,
     summary VARCHAR (32) NULL
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_id INT NOT NULL REFERENCES users (user_id)
);

CREATE TABLE costs (
    cost_id SERIAL NOT NULL PRIMARY KEY,
    amount DECIMAL (16,2) NOT NULL,
    summary VARCHAR (32) NULL
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        user_id INT NOT NULL REFERENCES users (user_id)
);
