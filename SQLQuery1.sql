--12
--SELECT gyarto AS marka,tipus AS modell,ar,szemelyek FROM szgk ;
--13
--SELECT DISTINCT gyarto +' '+ tipus AS [személygépkocsi típusa], CAST( ar  AS varchar)+ 'Ft' AS napidíj FROM szgk ;
--15
--18
SELECT *  FROM ugyfel 
ORDER BY szuldat;
--19
SELECT Top 5 WITH TIES *
FROM szgk
ORDER BY ar DESC;
--21
SELECT Top 10 PERCENT   gyarto,tipus, ar
FROM szgk
ORDER BY ar ASC;
--22
SELECT *
FROM szgk
WHERE ar<6000;
--23
SELECT *
FROM kolcsonzes INNER JOIN szgk ON kolcsonzes.rendszam = szgk.rendszam
WHERE (kidat BETWEEN  '2019-01-01' AND '2019-01-31') AND (visszadat BETWEEN  '2019-01-01' AND '2019-01-31') ; 
--25
SELECT *
FROM kolcsonzes 
WHERE kidat NOT LIKE '2019-01-%' AND visszadat NOT LIKE '2019-01-%' ; 
--27
SELECT *
FROM szgk
WHERE gyarto Not IN ('BMW','Toyota') ; 
--28
SELECT *
FROM ugyfel
WHERE lakcim  LIKE '8200 Veszprém%'  ; 