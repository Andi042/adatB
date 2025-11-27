--49
--SELECT nev,SUBSTRING(lakcim,0,5)AS Irányítószám FROM ugyfel
--50,51,52,53
--SELECT nev,LEN(nev),YEAR(GETDATE()-1)-YEAR(szuldat) AS kor FROM ugyfel ORDER BY kor DESC,nev ASC
--54
--SELECT DISTINCT MONTH(szuldat) AS Szülihónap FROM ugyfel
--55
--SELECT  DATEDIFF(month,szuldat,GETDATE())  AS Hónaposak FROM ugyfel  
--56
--SELECT DATEADD(day,-120,szuldat) AS [valós szüldat], szuldat AS [hivatalos szüldat] FROM ugyfel WHERE nev= 'Kovács Elek'
--58
--SELECT * FROM szgk WHEre rendszam LIKE'G%'
--*,*
--SELECt hnap,COUNT(kolcsID)
--FROM (SELECT
 --cast( YEAR(kidat)as varchar(4))+'-'+ 
--CASE WHEN MONTH(kidat)<10 THEN '0'ELSE '' END
--+cast(MONTH(kidat)as varchar(2)) AS hnap ,kolcsID
--FROM
 --kolcsonzes) AS t GROUP BY hnap
 --59
 --SELECT nev,CaSE when neme='f' Then 'ferfi' when neme='n' THEn 'no' ELSE '' end AS nem FROM ugyfel
 --60
 --SELECT generacio,COUNT(kolcsID) FROM(SELECT ugyfelID, nev,CaSE when ev BETWEEN 1963 AND 1980 Then 'X' when ev BETWEEN 1981 AND 1994 THEn 'Y' ELSE 'Z' end AS generacio FROM (SELECT  ugyfelID, nev, YEAR(szuldat) as ev FROM ugyfel) AS t)kolcsonzo INNER JOIN kolcsonzes ON kolcsonzo.ugyfelID=kolcsonzes.ugyfelID
 --GROUP BY generacio
--61
 --UPDATE   kolcsonzes SET ar = ar* 
 --SELECT * FROM(SELECT  rendszam,COUNT( t.felszID ) AS ids FROM(SELECT felszID FROM felszereltseg where felsz='GPS' OR felsz='Tolatóradar') AS t INNER JOIN szgk_felsz ON t.felszID=szgk_felsz.felszID Group by rendszam HAVING COUNT( t.felszID )>1)AS f INNER JOIN szgk ON szgk.rendszam=f.rendszam
 --67
 SELECT * 
 FROM ugyfel INNER JOIN kolcsonzes On ugyfel.ugyfelID=kolcsonzes.ugyfelID INNER JOIN szgk ON szgk.rendszam=kolcsonzes.rendszam 


