use movies;

SELECT title, year, length 
FROM movie
WHERE (length > 120 OR length is null)
    AND year < 2000;

SELECT name, gender
FROM moviestar 
WHERE name LIKE 'J%' 
    AND YEAR(birthdate) > 1948;

SELECT m.studioname, COUNT(DISTINCT(si.starname)) nums_actors
FROM movie m
    INNER JOIN starsin si  
        ON si.movietitle = m.title 
GROUP BY studioname;
    
SELECT ms.name, COUNT(si.movietitle)
FROM moviestar ms 
    LEFT OUTER JOIN starsin si 
        ON si.starname = ms.name 
GROUP BY ms.name;

SELECT m.studioName, m.title, m.year
FROM movie m
WHERE m.year = (
    SELECT MAX(m2.year)
    FROM movie m2
    WHERE m2.studioName = m.studioName
);

SELECT ms.name 
FROM moviestar ms 
WHERE ms.gender = 'M'
    AND YEAR(ms.birthdate) = ( SELECT MAX(YEAR(ms2.birthdate))
                             FROM moviestar ms2
                             WHERE ms2.gender = 'M');

SELECT t.studioname, t.starname, t.cnt_stars
FROM (SELECT m.studioname, si.starname, COUNT(*) as cnt_stars
        FROM movie m 
            INNER JOIN starsin si 
                ON m.title = si.movietitle 
        GROUP BY m.studioname, si.starname) t
WHERE t.cnt_stars = ( SELECT MAX(t2.cnt_stars)
                        FROM (SELECT m.studioname, si.starname, COUNT(*) as cnt_stars
                                FROM movie m 
                                    INNER JOIN starsin si 
                                        ON m.title = si.movietitle 
                                GROUP BY m.studioname, si.starname
                                ) t2
                        WHERE t.studioname = t2.studioname 
                    );

SELECT si.movietitle, si.movieyear, COUNT(si.starname) as cnt_stars
FROM starsin si
GROUP BY si.movietitle, si.movieyear
HAVING COUNT(si.starname) > 2;

use ships;

SELECT DISTINCT o.ship
FROM outcomes o
WHERE o.ship LIKE 'C%'
   OR o.ship LIKE 'K%';

SELECT s.name, c.country
FROM ships s
    INNER JOIN classes c 
        ON s.CLASS = c.CLASS
WHERE s.name NOT IN ( SELECT o.ship 
                      FROM outcomes o 
                      WHERE o.result = 'sunk');

SELECT c.country, COUNT (o.ship) AS num_sunk_ships
FROM classes c 
    LEFT OUTER JOIN ships s 
        ON s.class = c.class
    LEFT OUTER JOIN outcomes o 
        ON o.ship = s.name 
            AND o.result = 'sunk'
GROUP BY c.country;

SELECT o.battle
FROM outcomes o
GROUP BY o.battle
HAVING COUNT(*) > ( SELECT COUNT(*)
                    FROM outcomes o
                    WHERE o.battle = 'Guadalcanal');

SELECT o.battle
FROM outcomes o
    JOIN ships s 
        ON s.name = o.ship 
    JOIN classes c 
        ON c.class = s.class
GROUP BY o.battle
HAVING COUNT(DISTINCT c.country) > ( SELECT COUNT(DISTINCT c2.country)
                                     FROM classes c2
                                         JOIN ships s2
                                             ON s2.class = c2.class 
                                         JOIN outcomes o2 
                                             ON o2.ship = s2.name
                                     WHERE o2.battle = 'Surigao Strait');

SELECT s.name
FROM ships s
    JOIN classes c 
        ON s.class = c.class 
WHERE c.displacement = ( SELECT MIN(c2.displacement)
                         FROM classes c2  )
    AND c.numguns = ( SELECT MAX(c3.numguns)
                      FROM classes c3
                      WHERE c3.displacement = ( SELECT MIN(c4.displacement)
                                                  FROM classes c4  ));

SELECT COUNT(DISTINCT o.ship) AS cnt_ships
FROM outcomes o
    JOIN battles b 
        ON b.name = o.battle
WHERE o.result = 'damaged'
    AND b.date < ( SELECT b2.date
                         FROM battles b2
                            JOIN outcomes o2 
                                ON o2.battle = b2.name 
                         WHERE o.ship = o2.ship 
                            AND o2.result = 'ok')

SELECT o.ship
FROM outcomes o
    JOIN battles b 
        ON b.name = o.battle
WHERE o.result = 'damaged'
    AND b.date < ( SELECT b2.date
                         FROM battles b2
                            JOIN outcomes o2 
                                ON o2.battle = b2.name 
                         WHERE o.ship = o2.ship 
                            AND o2.result = 'ok'
                            AND o2.battle IN ( SELECT o.battle
                                               FROM outcomes o
                                               GROUP BY o.battle
                                               HAVING COUNT(*) > ( SELECT COUNT(*)
                                                                   FROM outcomes o
                                                                   WHERE o.battle = b.name
                                                                 )
                                             )
                 );


use pc;

SELECT l.model, l.code, l.screen
FROM laptop l 
WHERE (l.screen = 15
    AND l.model IN ( SELECT l2.model 
                     FROM laptop l2
                     WHERE l2.screen = 11 ))
    OR 
    (l.screen = 11
    AND l.model IN ( SELECT l2.model 
                     FROM laptop l2
                     WHERE l2.screen = 15 ));                

SELECT DISTINCT pc.model
FROM product p 
    JOIN pc
        ON pc.model = p.model
WHERE pc.price < ( SELECT MIN(l.price )
                   FROM laptop l 
                       JOIN product p2
                            ON p2.model = l.model
                   WHERE p2.maker = p.maker);

SELECT pc.model, AVG(pc.price) AS avg_price
FROM product p 
    JOIN pc
        ON pc.model = p.model
GROUP BY pc.model, p.maker
HAVING AVG(pc.price) < ( SELECT MIN(l.price )
                   FROM laptop l 
                       JOIN product p2
                            ON p2.model = l.model
                   WHERE p2.maker = p.maker);

SELECT pc.code, p.maker, COUNT(*) AS cnt_pc
FROM pc
    JOIN product p
        ON p.model = pc.model
    JOIN pc pc2
        ON pc2.price >= pc.price
GROUP BY pc.code, p.maker;








