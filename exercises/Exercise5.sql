--1
use pc;

select round(AVG(pc.speed), 2)
from pc;

select p.maker, AVG(l.screen)
from laptop l 
    inner join product p
        on p.model = l.model
group by p.maker;

select AVG(l.speed)
from laptop l 
where l.price > 1000;

select p.maker, round(AVG(pc.price), 2)
from pc 
    inner join product p 
        on p.model = pc.model
group by p.maker
having p.maker = 'A';

select t.maker, ROUND(AVG(t.price), 2)
from (select l.price, p.maker
    from product p 
        inner join laptop l 
            on l.model = p.model
    where p.maker = 'B'
    
    UNION ALL

    select pc.price, p.maker
    from product p
        inner join pc
            on pc.model = p.model
    where p.maker = 'B') t
group by t.maker

select pc.speed, AVG(pc.price)
from pc
group by pc.speed

select p.maker, COUNT(distinct pc.code) cnt 
from product p 
    inner join pc
        on p.model = pc.model
group by p.maker
having COUNT(distinct pc.code) >= 3

select p.maker, MAX(pc.price) price
from product p 
    inner join pc
        on pc.model = p.model
group by p.maker
having MAX(price) = (select MAX(price) 
                    from pc)

select pc.speed, AVG(pc.price) AvgPrice
from pc
group by pc.speed
having pc.speed > 800;

select p.maker, AVG(pc.hd) 
from product p 
    inner join pc 
        on pc.model = p.model
group by p.maker
having p.maker in (select p2.maker
                    from product p2
                        inner join printer pr 
                            on p2.model = pr.model)

--2
use ships;

select COUNT(c.CLASS) cnt
from classes c
group by c.[TYPE]
having c.[TYPE] = 'bb'

select c.[CLASS], AVG(c.NUMGUNS) AvgGuns
from CLASSES c 
where c.[TYPE] = 'bb'
group by c.[CLASS]

select AVG(t.AvgGuns) AvgGuns
from (select c.[CLASS], AVG(c.NUMGUNS) AvgGuns
    from CLASSES c 
    where c.[TYPE] = 'bb'
    group by c.[CLASS]) t

select s.class, MIN(s.launched) FirstYear, MAX(s.launched) LastYear
from ships s
group by s.class

select s.class, COUNT(*) CntSunk
from ships s 
    inner join outcomes o 
        on s.NAME = o.SHIP
where o.result = 'sunk'
group by s.class 

select s.class, COUNT(*) CntSunk
from ships s 
    inner join outcomes o 
        on s.NAME = o.SHIP
where o.result = 'sunk' 
    and s.class in ( select c1.class
                    from classes c1
                        inner join ships s 
                            on c1.class = s.class 
                    group by c1.class
                    having count(s.name) > 2)
group by s.class 

select c.country, AVG(c.bore) AvgBore
from classes c 
group by c.country 
