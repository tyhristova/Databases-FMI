--1
use movies;

select name
from starsin 
    join MOVIESTAR on starsin.STARNAME = MOVIESTAR.name
where GENDER='M' 
    and MOVIETITLE = 'The Usual Suspects';

select starname
from starsin 
    join movie on starsin.movietitle = movie.title
where starsin.movieyear = 1995 
    and movie.studioname = 'MGM'

select distinct(name)
from movie 
    join movieexec on PRODUCERC# = CERT#
where studioname = 'MGM'

select m1.title
from movie m1, movie m2
where m2.title = 'Star Wars' 
    and m1.length > m2.length;

select m1.name
from movieexec m1, movieexec m2
where m2.name = 'Stephen Spielberg' 
    and m1.networth > m2.networth

--2
use pc;

select maker, speed
from laptop 
    join product on laptop.model = product.model
where laptop.hd >= 9

(
select p.model, l.price
from product as p 
    join laptop as l on l.model = p.model
where p.maker = 'B'
)
UNION
(
select p.model, pr.price
from product as p 
    join printer as pr on pr.model = p.model
where p.maker = 'B'
)
UNION
(
select p.model, pc.price
from product as p 
    join pc on pc.model = p.model
where p.maker = 'B'
)

(select p.maker
from product as p 
    join laptop as l on p.model = l.model)
EXCEPT
(select p.maker
from product as p 
    join pc on p.model = pc.model)

select distinct(p1.hd)
from pc as p1, pc as p2
where p1.code != p2.code
    and p1.hd = p2.hd

select p1.model, p2.model
from pc as p1
    join pc as p2 on p1.speed = p2.speed and p1.ram = p2.ram
where p1.model < p2.model


--?
select distinct(p.maker)
from product as p 
    join pc on p.model = pc.model
where speed >= 400
--group by p.maker
--having count(distinct pc.code) >= 2

--3
use ships;

select s.name
from ships as s 
    join classes as c on s.class = c.class
where c.DISPLACEMENT > 50000

select s.name, c.displacement, c.numguns
from ships as s
    join classes as c on c.class = s.class
    join outcomes as o on o.ship = s.name
where o.battle = 'Guadalcanal';

select distinct(c2.country)
from classes c1, classes c2
where c1.country = c2.country
    and c1.type = 'bb'
    and c2.type = 'bc'

select distinct(o1.ship)
from Outcomes o1
    join Battles b1 on b1.name = o1.battle
    join Outcomes o2 on o2.ship = o1.ship
    join Battles b2 on b2.name = o2.battle
where o1.result = 'damaged'
    and b2.date > b1.date;