/* CREATE TABLES */

-- CREATE TABLE AIRLINES(
--     CODE CHAR(2) NOT NULL,
--     NAME VARCHAR(20) UNIQUE NOT NULL,
--     COUNTRY VARCHAR(50) NOT NULL,
--     PRIMARY KEY (CODE)
-- );

-- CREATE TABLE AIRPORTS(
--     CODE CHAR(3) NOT NULL,
--     NAME VARCHAR(50) UNIQUE NOT NULL,
--     COUNTRY VARCHAR(50) NOT NULL,
--     CITY VARCHAR(50) NOT NULL,
--     PRIMARY KEY (CODE)
-- );

-- CREATE TABLE AIRPLANES(
--     CODE CHAR(3) NOT NULL,
--     TYPE VARCHAR(30) NOT NULL,
--     SEATS INT NOT NULL,
--     YEAR INT NOT NULL,
--     PRIMARY KEY (CODE)
--  );

-- CREATE TABLE FLIGHTS(
--     FNUMBER CHAR(10) NOT NULL PRIMARY KEY,
--     AIRLINE_OPERATOR CHAR(2) NOT NULL REFERENCES AIRLINES(CODE),
--     DEP_AIRPORT CHAR(3) NOT NULL REFERENCES AIRPORTS(CODE),
--     ARR_AIRPORT CHAR(3) NOT NULL REFERENCES AIRPORTS(CODE),
--     FLIGHT_TIME TIME NOT NULL,
--     FLIGHT_DURATION INT NOT NULL,
--     AIRPLANE CHAR(3) NOT NULL REFERENCES AIRPLANES(CODE)
--  );

-- CREATE TABLE CUSTOMERS(
--     ID INT NOT NULL PRIMARY KEY,
--     FNAME VARCHAR(50) NOT NULL,
--     LNAME VARCHAR(50) NOT NULL,
--     EMAIL VARCHAR(50)
-- );

-- CREATE TABLE AGENCIES(
--     NAME VARCHAR(100) NOT NULL PRIMARY KEY,
--     COUNTRY VARCHAR(50) NOT NULL,
--     CITY VARCHAR(50) NOT NULL,
--     PHONE VARCHAR(50)
--  );

-- CREATE TABLE BOOKINGS(
--     CODE CHAR(6) NOT NULL PRIMARY KEY,
--     AGENCY VARCHAR(100) NOT NULL REFERENCES AGENCIES(NAME),
--     AIRLINE_CODE CHAR(2) NOT NULL REFERENCES AIRLINES(CODE),
--     FLIGHT_NUMBER CHAR(10) NOT NULL REFERENCES FLIGHTS(FNUMBER),
--     CUSTOMER_ID INT NOT NULL REFERENCES CUSTOMERS(ID),
--     BOOKING_DATE DATE NOT NULL,
--     FLIGHT_DATE DATE NOT NULL,
--     PRICE DECIMAL (9,2) NOT NULL,
--     STATUS INT NOT NULL
-- );

-- 1. Създайте изглед, който извежда име на авиокомпания оператор на полета, номер на полет
-- и брой пътници, потвърдили резервация за този полет. Тествайте изгледa.

CREATE VIEW approved_bookings AS
SELECT a.NAME, b.FLIGHT_NUMBER, COUNT(*) AS passengers
FROM BOOKINGS AS b 
    JOIN AIRLINES AS a 
        ON b.AIRLINE_CODE = a.CODE
WHERE b.STATUS = 1
GROUP BY a.NAME, b.FLIGHT_NUMBER;

-- 2. Създайте изглед, който за всяка агенция извежда името на клиента с най-много
-- резервации. Тествайте изгледa.

CREATE VIEW customer_with_most_bookings AS
SELECT b.AGENCY, c.FNAME, c.LNAME, COUNT(*) AS bookings
FROM BOOKINGS AS b
    JOIN CUSTOMERS AS c
        ON b.CUSTOMER_ID = c.ID
GROUP BY b.AGENCY, c.FNAME, c.LNAME
HAVING COUNT(*) = (
    SELECT MAX(cnt) 
    FROM (
        SELECT COUNT(*) AS cnt
        FROM BOOKINGS b2
        WHERE b2.AGENCY = b.AGENCY
        GROUP BY b2.CUSTOMER_ID
    ) AS sub
);

-- 3. Създайте изглед за таблицата Agencies, който извежда всички данни за агенциите от град
-- София. Дефинирайте изгледa с CHECK OPTION. Тествайте изгледa.

CREATE VIEW v_SF_Agencies AS
SELECT * 
FROM AGENCIES a
WHERE a.city = 'Sofia'
WITH CHECK OPTION

INSERT INTO v_SF_Agencies VALUES ('Test Agency', 'Bulgaria', 'Sofia', '123456');

-- 4. Създайте изглед за таблицата Agencies, който извежда всички данни за агенциите, такива
-- че телефонните номера на тези агенции да имат стойност NULL. Дефинирайте изгледa с
-- CHECK OPTION. Тествайте изгледa.

CREATE VIEW v_SF_PH_Agencies AS
SELECT * 
FROM AGENCIES a
WHERE a.phone IS NULL AND a.city = 'Sofia'
WITH CHECK OPTION

INSERT INTO v_SF_PH_Agencies VALUES ('Test Agency', 'Bulgaria', 'Sofia', NULL);

-- 5. Опитайте се да вмъкнете следните редове през изгледите от задачи 3 и 4. Какво се
-- случва?
-- INSERT INTO v_SF_Agencies
-- VALUES('T1 Tour', 'Bulgaria', 'Sofia','+359');   --> da
-- INSERT INTO v_SF_PH_Agencies
-- VALUES('T2 Tour', 'Bulgaria', 'Sofia',null);   --> da
-- INSERT INTO v_SF_Agencies
-- VALUES('T3 Tour', 'Bulgaria', 'Varna','+359');   --> ne
-- INSERT INTO v_SF_PH_Agencies
-- VALUES('T4 Tour', 'Bulgaria', 'Varna',null);   --> ne
-- INSERT INTO v_SF_PH_Agencies
-- VALUES('T4 Tour', 'Bulgaria', 'Sofia','+359');   --> ne

-- 6. Кои от горните изгледи са updateable (т.е. върху тях могат да се изпълняват DML
-- оператори)?   --> all

-- 7. Изтрийте създадените изгледи.

DROP VIEW approved_bookings;
DROP VIEW customer_with_most_bookings;
DROP VIEW v_SF_Agencies;
DROP VIEW v_SF_PH_Agencies;


-- Индекси

-- 8. Създайте подходящ/и индекс/и върху таблицата Product от базата от данни PC.

CREATE INDEX idx_product_maker ON Product(maker)
CREATE INDEX idx_product_type ON Product(type)

-- 9. Създайте подходящи индекси върху таблиците Classes, Ships, Battles, Outcomes от базата
-- от данни Ships.

CREATE INDEX idx_ships_class ON Ships(class)
CREATE INDEX idx_outcome_ship ON Outcomes(ship)
CREATE INDEX idx_outcomes_battle ON Outcomes(battle)
CREATE INDEX idx_classes_type ON Classes(type)

-- 10. Изтрийте създадените индекси.

DROP INDEX idx_ships_class ON Ships
DROP INDEX idx_outcome_ship ON Outcomes
DROP INDEX idx_outcomes_battle ON Outcomes
DROP INDEX idx_classes_type ON Classes
