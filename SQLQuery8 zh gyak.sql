--zh gyak

--1 IMPORTANT
drop table if exists szgk2,egyfel2

select *
into szgk2
from db1..szgk

select *
into ugyfel2
from db1..ugyfel
--2
Select gyarto,Year(GETDATE())-min(evjarat) as kor from szgk group by gyarto
--3 CONCAT
select len(nev)as nev_hossz, count(nev) as darab 
from (select concat(gyarto ,' ',tipus) as nev from szgk where evjarat is not null and gyarto is not null and tipus is not null)as x
group by len(nev)
--4
select gyarto,tipus,ar,
case when ar<6000 then 'budget'
when ar>11000 then 'luxury'
else 'normal'
end as kategoria
from szgk where kolcsonozheto is not null and kolcsonozheto =1
--5 miért huzza alá?
drop view v_toyotak

create view v_toyotak as (select * from szgk where gyarto ='Toyota')
with check option -- <-adatmanipulacios cucc
--6
alter table orszag add  idx_uniqe_orszag int unique
--7 év?

select ugyfelID , count(datediff(day,kidat,visszadat )) as[kolcs sza]
from kolcsonzes
group by ugyfelID 
having avg(datediff(day,kidat,visszadat ))>6--datediff
--8
--select max(ugyfel.nev) from kolcsonzes inner join szgk on kolcsonzes.rendszam=szgk.rendszam inner join ugyfel on ugyfel.ugyfelID=kolcsonzes.ugyfelID where  group by ugyfel.ugyfelID 
with x as (select ugyfelID  from kolcsonzes inner join szgk on kolcsonzes.rendszam=szgk.rendszam where gyarto ='Chevrolet' or gyarto='BMW' group by ugyfelID having count(distinct gyarto)>1)
select nev, szuldat from ugyfel inner join x on x.ugyfelID=ugyfel.ugyfelID 
--9
select * from szgk
intersect
select * from kolcsonzes where ugyfelID in (select  ugyfelID,max(kidat)  from kolcsonzes group by ugyfelID)

select ugyfel.nev
from ugyfel
Join kolcsonzes
join szgk
where kolcsonzes.kidat=(select max(kidat)  from kolcsonzes group by ugyfelID)
and szgk.gyarto='Olel'
--10
--datediff(min) group by 3
--11
--where not exist(select 1 )
--12 cta=with a as (select)
--+1