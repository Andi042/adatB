--insert into ugyfel(nev) values ('Vincs Eszter')
--Select * from orszag2
--insert into szgk(rendszam,gyarto,tipus,ar,evjarat) values ('ABC124','Trabant','Combi',1000,year(GETDATE())+1)
--CREATE TABLE orszag2 (orszagID CHAR(3) NOT NULL PRIMARY KEY,orszag VARCHAR(15))  INSERT INTO orszag2 SELECT * FROM orszag
--                ||
--select * into orszag2 from orszag
--select*into teszt from szgk where evjarat>2017 
--select * from szgk
--select *into NEPSZERU from szgk where gyarto ='Toyota'          létrehoz
--insert *into NEPSZERU from szgk where gyarto ='Mazda'           beilleszt

--UPDATE ugyfel SET hanyszor = k.db FROM ugyfel AS u JOIN (SELECT ugyfelID, COUNT(*) AS db FROM kolcsonzes GROUP BY ugyfelID) AS k ON u.ugyfelID = k.ugyfelID
--ALTER TABLE ugyfel ADD hanyszor INT

--update top(3) szgk  set ar =ar*0.9 order by ar desc                                 why error?
--delete from ugyfel where ugyfelID not in(select ugyfelID from kolcsonzes)
--delete from ugyfel where kolcsID not in(select top 3 kolcsID from kolcsonzes order by )   whyyyyyyyyyyyy