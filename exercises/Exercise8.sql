--movies:

--1. Да се вмъкне информация за актрисата Nicole Kidman. За нея знаем само, че е родена на
--20.06.1967.

INSERT INTO moviestar(name, birthdate) VALUES ('Nicole Kidman', '1967-06-20');

--2. Да се изтрият всички продуценти с нетни активи под 30 милиона.

DELETE FROM movieexec 
WHERE networth < 30000000;

--3. Да се изтрие информацията за всички филмови звезди, за които не се знае адреса.

DELETE FROM moviestar 
WHERE address IS NULL;

--PC:

--4. Използвайте две INSERT заявки. Съхранете в базата данни факта, че персонален компютър
--модел 1100 е направен от производителя C, има процесор 2400 MHz, RAM 2048 MB, твърд диск
--500 GB, 52x оптично дисково устройство и струва $299. Нека новият компютър има код 12.
--Забележка: модел и CD са от тип низ.

INSERT INTO product(model,maker,type) 
    VALUES ('1100','C','pc')

INSERT INTO pc(code,model,speed,ram,hd,cd,price)
    VALUES (12,'1100',2400,2048,500,'52x',299)

--5. Да се изтрие наличната информация в таблицата PC за компютри модел 1100.

DELETE FROM pc
WHERE model = '1100'

--6. Да се изтрият от таблицата Laptop всички лаптопи, направени от производител, който не
--произвежда принтери.

DELETE FROM laptop
WHERE model IN (SELECT p.model
                FROM product p 
                WHERE p.maker NOT IN (SELECT DISTINCT p2.maker 
                                      FROM product p2
                                          INNER JOIN printer pr
                                              ON p2.model = pr.model));

select * from laptop

--7. Производител А купува производител B. На всички продукти на В променете производителя да
--бъде А.

UPDATE product
SET maker = 'A'
WHERE maker = 'B'

--8. Да се намали наполовина цената на всеки компютър и да се добавят по 20 GB към всеки твърд
--диск.

UPDATE pc
SET price = price / 2, hd = hd+20

--9. За всеки лаптоп от производител B добавете по един инч към диагонала на екрана.

UPDATE laptop
SET screen = screen + 1
WHERE code IN (SELECT code
FROM laptop l
JOIN product p ON l.model=p.model
WHERE p.maker = 'A')

use ships;

-- 1 --
INSERT INTO classes
VALUES ('Nelson', 'bb', 'Britain', 9, 16, 34000)

INSERT INTO ships
VALUES ('Nelson', 'Nelson', 1927),
('Rodney', 'Nelson', 1927);

-- 2 --
DELETE FROM ships
WHERE name IN (SELECT ship
FROM outcomes
WHERE result = 'sunk')

-- 3 --
SELECT * FROM classes
UPDATE classes
SET bore = bore * 2.5 , displacement = displacement * 1.1