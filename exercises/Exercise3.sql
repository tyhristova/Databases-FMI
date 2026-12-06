-- 1
use movies;

--?
select ms.name
from moviestar ms
    join movieexec mx ON ms.name = mx.name
where ms.gender = 'F'
    and mx.networth > 10000000;

--1.2
select ms.name
from MOVIESTAR ms
where ms.name not in ( select mx.name
                        from MOVIEEXEC mx)

--1.3
select m1.title
from movie m1
where m1.length > ALL ( select m2.length
                        from movie m2
                        where m2.title = 'Star Wars')

--1.4
select m1.TITLE, mx1.NAME
from movie m1 join movieexec mx1 on m1.PRODUCERC# = mx1.CERT#
where mx1.NETWORTH > ALL ( select mx2.NETWORTH
                            from MOVIEEXEC mx2
                            where mx2.NAME = 'Merv Griffin')


--2
use pc;

--2.1
select *
from product p1
where p1.model IN ( select pc1.model
                        from pc pc1
                        where pc1.speed > 500
                     )

--2.2
select code, model, price
from printer p1
where p1.price >= ALL ( select p2.price
                        from printer p2)

--2.3
select l1.*
from laptop l1
where l1.speed < ALL ( select pc.speed
                        from pc)

--2.4
select model, price
from (
    select model, price from PC
    union
    select model, price from Laptop
    union
    select model, price from Printer
) as products
where price >= ALL (select price
                    from (
                            select model, price from PC
                            union
                            select model, price from Laptop
                            union
                            select model, price from Printer
                        ) as products2
                    );

--2.5
select maker
from product p1 join printer pr1 on p1.model = pr1.model
where pr1.color = 'y' 
    and pr1.price <= ALL ( select pr2.price
                    from printer pr2
                    where pr2.color = 'y')

--2.6
select distinct maker
from product join pc on product.model = pc.model 
where pc.ram <= ALL ( select pc2.ram
                        from pc pc2)
    and  pc.speed >= ALL (select pc3.speed
                            from pc pc3
                            where pc3.ram <= ALL ( select pc2.ram
                                                    from pc pc2))


--3
use ships;

--3.1
select distinct COUNTRY
from classes c
where c.NUMGUNS >= ALL (select c2.NUMGUNS
                        from classes c2)

--3.2
select distinct c.CLASS
from ships s
    join classes c on c.CLASS = s.CLASS
    join outcomes o on o.SHIP = s.NAME
where o.RESULT = 'sunk'

--3.3
select s.NAME, s.CLASS
from ships s 
    join classes c on c.CLASS = s.CLASS
where c.BORE = 16

--3.4
select b.NAME
from outcomes o 
    join ships s on o.SHIP = s.NAME
    join battles b on o.BATTLE = b.NAME
where s.CLASS = 'Kongo'

--3.5
select s.CLASS, s.NAME
from ships s
    join classes c on c.CLASS = s.CLASS
where c.NUMGUNS >= ALL ( select c2.NUMGUNS
                        from classes c2
                        where c2.BORE = c.BORE)
order by s.CLASS asc