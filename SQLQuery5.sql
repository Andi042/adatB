--SELECT * 
--From kolcsonzes  INNER JOIN szgk On szgk.rendszam=kolcsonzes.rendszam
--WHERE szgk.evjarat=YEAR(kolcsonzes.kidat)

--SELECT * 
--From kolcsonzes  INNER JOIN szgk On szgk.rendszam=kolcsonzes.rendszam
--WHERE exists(select 1 from kolcsonzes k where szgk.evjarat=year(kidat)and k.rendszam=szgk.rendszam)

--SELECT * 
--From  orszag
--WHERE not exists(select 1 from ugyfel  where  orszag.orszagID=ugyfel.orszagID )
--hiba
--With opelel as (select * from szgk WHERE gyarto="Opel")
--SELECT * 
--From kolcsonzes  INNER JOIN opelel On opelel.rendszam=kolcsonzes.rendszam
--WHERE (kolcsdij)<( SElect AvG(kolcsonzes.kolcsdij) From kolcsonzes)
--hiba
--WITH x AS (SELECT * FRom ugyfel WHERE YEAR(szuldat) >1994 )
--SELECT *
--FROM ugyfel  LEFT JOIN kolcsonzes  ON ugyfel.ugyfelID = kolcsonzes.ugyfelID

--Select * From kolcsonzes  INNER JOIN szgk On szgk.rendszam=kolcsonzes.rendszam WHERE gyarto = 'BMW'

--Select * From kolcsonzes  INNER JOIN (SELECT * FROM szgk WHERE gyarto = 'BMW') AS F On F.rendszam=kolcsonzes.rendszam

--Select * From kolcsonzes  WHERE  exists(SELECT * FROM szgk WHERE gyarto = 'BMW' and szgk.rendszam=kolcsonzes.rendszam)

--CreAte VIeW V_feriak  AS (select ugyfelID,neme,nev from ugyfel where neme='f')
--go 
--DROP VIEW  if exists V_feriak
CreAte  OR Alter VIeW V_feriak  AS (select ugyfelID,neme,nev from ugyfel where neme='f')