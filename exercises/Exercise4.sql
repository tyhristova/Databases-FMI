--1
use movies;

--1.1
select m.TITLE, mx.NAME
from MOVIE as m 
    inner join MOVIEEXEC as mx on mx.CERT# = m.PRODUCERC#
where mx.NAME = ( select mx2.NAME
                    from MOVIE as m2
                        join MOVIEEXEC as mx2 on mx2.CERT# = m2.PRODUCERC#
                    where m2.TITLE = 'Star Wars')

--1.2
select distinct mx.NAME
from MOVIE as m 
    inner join MOVIEEXEC as mx on m.PRODUCERC# = mx.CERT#
where m.TITLE = ANY ( select si.MOVIETITLE
                    from MOVIE as m2 join STARSIN as si on m2.TITLE = si.MOVIETITLE
                    where si.STARNAME = 'Harrison Ford')

--1.3
select distinct m.STUDIONAME, si.STARNAME
from movie m 
    inner join STARSIN si
        on m.TITLE = si.MOVIETITLE and m.[YEAR] = si.MOVIEYEAR 
order by m.STUDIONAME asc

--1.4
select si.STARNAME, mx.NETWORTH, m.TITLE
from MOVIE as m 
    inner join STARSIN as si 
        on m.TITLE = si.MOVIETITLE
    inner join MOVIEEXEC as mx 
        on m.PRODUCERC# = mx.CERT#
where mx.NETWORTH >= ALL ( select mx2.NETWORTH
                            from MOVIEEXEC as mx2)

--1.5
select ms.NAME, si.MOVIETITLE
from MOVIESTAR as ms
    left outer join STARSIN as si on ms.NAME = si.STARNAME
where si.MOVIETITLE is NULL

--2
use pc;

--2.1
select p.maker, p.model, p.type
from product p
    left outer join pc 
        on p.model = pc.model
where p.type = 'PC'
    and pc.model is null

--2.2
select distinct p.maker
from product p 
where p.type = 'Laptop' 
    and p.maker = ANY ( select p2.maker
                    from product p2
                    where p2.type = 'Printer') 

--or

select maker 
from product 
where [type] = 'Laptop'

intersect

select maker 
from product
where [type] = 'Printer'

--2.3
select distinct l1.hd
from laptop l1 
    inner join laptop l2 
        on l1.hd = l2.hd
        and l1.model != l2.model


--2.4
select *
from pc 
    left outer join product p 
        on p.model = pc.model
where p.maker is null

--3
use ships;

--3.1
select *
from ships s
    left outer join classes c on s.CLASS = c.CLASS

--3.2
select * 
from ships s 
    full outer join classes c 
        on s.CLASS = c.CLASS

--3.3
select c.COUNTRY, s.NAME
from CLASSES c 
    join ships s 
        on s.CLASS = c.CLASS
where s.NAME not in ( select o.SHIP
                        from OUTCOMES o)
order by c.COUNTRY asc

--3.4
select s.name as 'Ship Name'
from ships s
    inner join classes c 
        on s.class = c.class
where s.LAUNCHED = '1916'
    and c.NUMGUNS >= 7

--3.5
select o.SHIP, b.NAME, b.[DATE]
from OUTCOMES o 
    inner join BATTLES b 
        on o.RESULT = 'sunk'
            and o.BATTLE = b.NAME
order by b.NAME asc

--3.6
select s.NAME, c.DISPLACEMENT, s.LAUNCHED
from classes c 
    inner join ships s 
        on c.CLASS = s.CLASS
            and c.CLASS = s.NAME

--3.7
select *
from classes c 
where c.CLASS not in ( select s.class
                        from ships s )

--3.8
select s.NAME, c.DISPLACEMENT, c.NUMGUNS, o.RESULT
from ships s 
    inner join classes c 
        on c.CLASS = s.CLASS
    inner join OUTCOMES o 
        on s.NAME = o.SHIP
            and o.BATTLE = 'North Atlantic'
