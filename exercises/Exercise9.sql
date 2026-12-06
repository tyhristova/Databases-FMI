--Задача 1

--a) Дефинирайте следните релации:
--−Product (maker, model, type), където:
--− модел е низ от точно 4 символа,
--− производител е низ от точно 1 символ,
--− тип е низ до 7 символа;
--−Printer (code, model, price), където:
--− код е цяло число,
--− модел е низ от точно 4 символа,
--− цена с точност до два знака след десетичната запетая;
CREATE TABLE Product
(
    maker CHAR(1) NOT NULL,
    model CHAR(4) NOT NULL,
    type VARCHAR(7) NOT NULL,

    CONSTRAINT pk_product PRIMARY KEY (model),
    CONSTRAINT ck_product_type CHECK (type IN ('PC', 'Laptop', 'Printer'))
);

CREATE TABLE Printer
(
    code INT NOT NULL,
    model CHAR(4) NOT NULL,
    price DECIMAL(10,2) NOT NULL,

    CONSTRAINT pk_printer PRIMARY KEY (code),
    CONSTRAINT fk_printer FOREIGN KEY (model) REFERENCES Product(model)
);

--б) Добавете кортежи с примерни данни към новосъздадените релации.
INSERT INTO Product
    (maker, model, type)
VALUES
    ('A', '1001', 'PC'),
    ('A', '1002', 'Laptop');

INSERT INTO Printer
    (code, model, price)
VALUES
    (1, '2001', 199.99),
    (2, '2002', 349.99);

--в) Добавете към релацията Printer атрибути:
--− type - низ до 6 символа (забележка: type може да приема стойност
--'laser', 'matrix' или 'jet'),
--− color - низ от точно 1 символ, стойност по подразбиране 'n'
--(забележка: color може да приема стойност 'y' или 'n').
ALTER TABLE Printer
    ADD type  VARCHAR(6) NOT NULL 
        CONSTRAINT ck_printer_type  CHECK (type  IN ('laser', 'matrix', 'jet')),
        
        color CHAR(1)    NOT NULL DEFAULT 'n' 
        CONSTRAINT ck_printer_color CHECK (color IN ('y', 'n'));

--г) Напишете заявка, която премахва атрибута price от релацията Printer.
ALTER TABLE Printer
    DROP COLUMN price;

--д) Изтрийте релациите, които сте създали в Задача 1.
ALTER TABLE Printer 
    DROP CONSTRAINT fk_printer;

DROP TABLE Product;
DROP TABLE Printer;


--Задача 2

--а) Нека създадем мини вариант на Facebook. Искаме да имаме следните
--релации (може да предложите и друг вариант):
--− Users: уникален номер (id), email, парола, дата на регистрация.
--− Friends: двойки от номера на потребители, напр. ако 12 е приятел на 21, 25 и
--40, ще има кортежи (12,21), (12,25), (12,40).
--− Walls: номер на потребител, номер на потребител написал съобщението, текст
--на съобщението, дата.
--− Groups: уникален номер, име, описание (по подразбиране - празен низ).
--− GroupMembers: двойки от вида номер на група - номер на потребител.
CREATE TABLE Users
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    email VARCHAR(64) NOT NULL,
    password VARCHAR(128) NOT NULL,
    registrationDate DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT uq_users_email UNIQUE (email),
    CONSTRAINT ck_users_email CHECK (email LIKE '%@%.%'),
    CONSTRAINT ck_users_passwd CHECK (LEN(password) >= 8)
);

CREATE TABLE Friends
(
    userId1 INT NOT NULL,
    userId2 INT NOT NULL,

    CONSTRAINT pk_friends PRIMARY KEY (userId1, userId2),
    CONSTRAINT fk_friends_user1 FOREIGN KEY (userId1) REFERENCES Users(id),
    CONSTRAINT fk_friends_user2 FOREIGN KEY (userId2) REFERENCES Users(id),

    CONSTRAINT ck_friends_noself CHECK (userId1 <> userId2),
    -- <> -> !=

    CONSTRAINT ck_friends_order CHECK (userId1 < userId2)
);

CREATE TABLE Walls
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    wallOwnerId INT NOT NULL,
    authorId INT NOT NULL,
    message VARCHAR(1000) NOT NULL,
    postDate DATETIME NOT NULL DEFAULT GETDATE(),

    CONSTRAINT fk_walls_owner  FOREIGN KEY (wallOwnerId) REFERENCES Users(id),
    CONSTRAINT fk_walls_author FOREIGN KEY (authorId)    REFERENCES Users(id)
);

CREATE TABLE Groups
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(500) NOT NULL DEFAULT '',

    CONSTRAINT uq_groups_name UNIQUE (name)
);

CREATE TABLE GroupMembers
(
    groupId INT NOT NULL,
    userId INT NOT NULL,

    CONSTRAINT pk_groupmembers         PRIMARY KEY (groupId, userId),
    CONSTRAINT fk_groupmembers_group   FOREIGN KEY (groupId) REFERENCES Groups(id),
    CONSTRAINT fk_groupmembers_user    FOREIGN KEY (userId)  REFERENCES Users(id)
);

--б) Добавете кортежи с примерни данни към новосъздадените релации.
INSERT INTO Users
    (email, password)
VALUES
    ('ivan@gmail.com', 'secret123');

INSERT INTO Friends
VALUES
    (12, 21);
INSERT INTO Friends
VALUES
    (12, 25);

INSERT INTO Walls
    (wallOwnerId, authorId, message)
VALUES
    (1, 2, 'Здравей Мария!');

INSERT INTO Groups
    (name)
VALUES
    ('Facebook group');

INSERT INTO GroupMembers
VALUES
    (1, 12);
INSERT INTO GroupMembers
VALUES
    (1, 21);

--Задача на Велин
--Намерете най-дългия период в който работниците са работили паралелно 
CREATE TABLE track
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(24) NOT NULL,
    project VARCHAR(8) NOT NULL,
    startDate DATE NOT NULL,
    endDate DATE NOT NULL,
    CONSTRAINT uq_tr1 UNIQUE (name, project),
    CONSTRAINT ck_tr2 CHECK (endDate > startDate)
);

SELECT
    A.name AS Worker1,
    B.name AS Worker2,

    CASE WHEN A.StartDate > B.StartDate 
         THEN A.StartDate 
         ELSE B.StartDate 
    END AS OverlapStart,

    CASE WHEN A.EndDate < B.EndDate 
         THEN A.EndDate 
         ELSE B.EndDate 
    END AS OverlapEnd,

    DATEDIFF(DAY,
        CASE WHEN A.StartDate > B.StartDate 
             THEN A.StartDate ELSE B.StartDate END,
        CASE WHEN A.EndDate < B.EndDate 
             THEN A.EndDate ELSE B.EndDate END
    ) AS OverlapDays
FROM track A
    JOIN track B
    ON A.name < B.name --за да не сравняваме Ivan с Ivan, и да не получим двойки наобратно (Ivan-Maria И Maria-Ivan)
        AND A.StartDate <= B.EndDate
        AND A.EndDate >= B.StartDate
ORDER BY OverlapDays DESC;
