--SELECT kod,nev,CONCAT(kod,'@',nev) AS teljes --concat makes non text into text
--FROM null_table
--WHERE kod IS NOT NULL
SELECT *
FROM null_table
WHERE nev NOT IN (SELECT nev
FROM null_table
WHERE kod IS NULL) 
--29
--SELECT * FROM ugyfel WHERE telefon IS NULL AND telefon LIKE ''
--30
--SELECT * FROM ugyfel WHERE telefon LEN(ISNULL(telefon,''))>=1
--31
--UPDATE ugyfel  Set telefon=NULL WHERE telefon LiKE ' '
--SELECT * FROM ugyfel

--32
SELECT nev, orszag.orszag FROM ugyfel RIGHT JOIN orszag ON ugyfel.orszagID=orszag.orszagID
ORDER BY orszag.orszag, nev
--34
SELECT nev, kidat, szgk.rendszam  FROM kolcsonzes INNER JOIN ugyfel ON kolcsonzes.ugyfelID=ugyfel.ugyfelID INNER JOIN szgk ON szgk.rendszam=kolcsonzes.rendszam WHERE gyarto LIKE 'BMW' OR gyarto LIKE 'Fiat'
--35
SELECT nev FROM ugyfel FULL JOIN kolcsonzes ON ugyfel.ugyfelID=kolcsonzes.ugyfelID WHERE kolcsonzes.ugyfelID IS NULL OR kolcsonzes.ugyfelID LIKE '' ORDER BY nev
