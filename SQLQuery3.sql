SELECT  ugyfel.orszagID,neme, COUNT(ugyfelID) FROM ugyfel INNER JOIN orszag ON ugyfel.orszagID=orszag.orszagID
GROUP BY ugyfel.orszagID,neme

SELECT neme,AVG(YEAR(GETDATE())-YEAR(szuldat)+0.0) from ugyfel WHERE lakcim LIKE '%Veszprém,%' GROUP BY neme


SELECT * FROM kolcsonzes
--36
SELECT COUNT(rendszam) FROM szgk
--37
SELECT COUNT( DISTINCT gyarto) FROM szgk
--38 39
SELECT  uzemanyag, SUM(szemelyek) AS summed_up,AVG(YEAR(GETDATE())-evjarat+0.0) AS kor FROM szgk  GROUP BY uzemanyag HAVING uzemanyag='diesel'
--40
SELECT gyarto, COUNT(rendszam) AS countedrsz FROM szgk GROUP BY gyarto ORDER BY countedrsz DESC 
--41 42 STRING_AGG(rendszam,';')WITHIN GROUP ( ORDER BY rendszam ASC  ) AS Rendszámok
SELECT gyarto,STRING_AGG(rendszam,';')WITHIN GROUP ( ORDER BY rendszam ASC  ) AS Rendszámok FROM szgk GROUP BY gyarto 
--43
SELECT COUNT(kolcsonzes.kolcsID) AS kolcsonzsek,ugyfel.ugyfelID, nev FROM ugyfel LEFT JOIN kolcsonzes ON ugyfel.ugyfelID=kolcsonzes.ugyfelID GROUP BY nev,ugyfel.ugyfelID ORDER BY kolcsonzsek DESC
--44
SELECT COUNT(kolcsonzes.kolcsID) AS kolcsonzsek, nev FROM ugyfel LEFT JOIN kolcsonzes ON ugyfel.ugyfelID=kolcsonzes.ugyfelID GROUP BY nev,ugyfel.ugyfelID HAVING COUNT(kolcsonzes.kolcsID)>15 ORDER BY kolcsonzsek DESC
--45
SELECT COUNT(kolcsonzes.kolcsID) AS kolcsonzsek,gyarto, nev FROM ugyfel LEFT JOIN kolcsonzes ON ugyfel.ugyfelID=kolcsonzes.ugyfelID INNER JOIN  szgk ON szgk.rendszam=kolcsonzes.rendszam GROUP BY nev,gyarto,ugyfel.ugyfelID ORDER BY ugyfel.nev ASC,kolcsonzsek DESC
--46
SELECT gyarto, COUNT(kolcsonzes.kolcsID),SUM(kolcsonzes.kolcsdij+potdij-kedvezmeny) AS kolcsonzsek FROM szgk INNER JOIN kolcsonzes ON szgk.rendszam=kolcsonzes.rendszam GROUP BY gyarto ORDER BY kolcsonzsek DESC
--47
SELECT  TOP 1 With TIES gyarto ,COUNT(rendszam) AS valasztek FROM szgk WHERE szemelyek=7 GROUP BY gyarto ORDER BY valasztek DESC
--48
SELECT  TOP 1 With TIES  szgk.rendszam,COUNT(kolcsonzes.kolcsID) AS nevezes FROM szgk INNER JOIN kolcsonzes ON szgk.rendszam=kolcsonzes.rendszam GROUP BY szgk.rendszam ORDER BY nevezes DESC

