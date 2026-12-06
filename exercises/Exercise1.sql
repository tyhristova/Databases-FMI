--1
use movies;

select address
from studio
where name='Disney';

select birthdate
from moviestar
where name LIKE 'Jack%';

select starname
from starsin
where movieyear = 1980 
    or movietitle LIKE 'Knight%';

select name
from movieexec
where networth > 10000000;

select name
from moviestar
where gender='M' 
    or address LIKE 'Prefect Rd.%';

--2
use pc;

select model, speed as MHz, ram as GB
from pc
where price <1200;

select distinct(maker)
from product
where type = 'Printer';

select model, ram, screen
from laptop
where price > 1000;

select *
from printer
where color = 'y';

select model, speed, hd
from pc
where price< 2000 
    and (cd LIKE '12x%' or cd LIKE '16x%')

--3
use ships;

select class, country
from classes
where numguns<10 ;

select name as ShipName
from ships
where launched<1918;

select ship, battle
from outcomes
where result = 'sunk';

select name
from ships
where name like class;

select name
from ships
where name like 'R%';

select name
from ships
where name like ' %';