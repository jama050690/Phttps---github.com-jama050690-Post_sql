Create database Join;
Create table users (
    UserID int primary key,
    UserName varchar(50),
    DepartmentID int
);
Create table orders (
    OrderID int primary key,
    UserID int,
    Product varchar(50),
    FOREIGN KEY (UserID) REFERENCES users(UserID)
);
Select users.UserName, orders.Product FROM users JOIN orders ON users.UserID = orders.UserID;
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    product VARCHAR(255) NOT NULL,
);

INSERT INTO users (name) VALUES ('Ali'), ('Vali'), ('Guli');
INSERT INTO orders (user_id, product) VALUES (1, 'Laptop'), (1, 'Mouse'), (2, 'Keyboard'), (4, 'Monitor');
SELECT users.name, orders.product FROM users JOIN orders ON users.id = orders.user_id;  
