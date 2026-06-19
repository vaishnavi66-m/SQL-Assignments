CREATE DATABASE salesdb;
USE salesdb;

CREATE TABLE salespeople (
    snum INT PRIMARY KEY,
    sname VARCHAR(50),
    city VARCHAR(50),
    comm DECIMAL(4,2)
);

INSERT INTO salespeople VALUES
(1001,'Peel','London',0.12),
(1002,'Serres','San Jose',0.13),
(1004,'Motika','London',0.11),
(1007,'Rafkin','Barcelona',0.15),
(1003,'Axelrod','New York',0.10);

CREATE TABLE cust (
    cnum INT PRIMARY KEY,
    cname VARCHAR(50),
    city VARCHAR(50),
    rating INT,
    snum INT,
    FOREIGN KEY (snum) REFERENCES salespeople(snum)
);

INSERT INTO cust VALUES
(2001,'Hoffman','London',100,1001),
(2002,'Giovanne','Rome',200,1003),
(2003,'Liu','San Jose',300,1002),
(2004,'Grass','Berlin',100,1002),
(2006,'Clemens','London',300,1007),
(2007,'Pereira','Rome',100,1004);

CREATE TABLE orders (
    onum INT PRIMARY KEY,
    amt DECIMAL(10,2),
    odate DATE,
    cnum INT,
    snum INT,
    FOREIGN KEY (cnum) REFERENCES cust(cnum),
    FOREIGN KEY (snum) REFERENCES salespeople(snum)
);

INSERT INTO orders VALUES
(3001,18.69,'1994-10-03',2008,1007),
(3003,767.19,'1994-10-03',2001,1001),
(3002,1900.10,'1994-10-03',2007,1004),
(3005,5160.45,'1994-10-03',2003,1002),
(3006,1098.16,'1994-10-04',2008,1007),
(3009,1713.23,'1994-10-04',2002,1003),
(3007,75.75,'1994-10-05',2004,1002),
(3008,4723.00,'1994-10-05',2006,1001),
(3010,1309.95,'1994-10-06',2004,1002),
(3011,9891.88,'1994-10-06',2006,1001);

INSERT INTO cust VALUES
(2008,'Brown','Barcelona',200,1007);

Select snum, sname, city, comm
from salespeople;

Select distinct snum
from orders;

Select sname,comm
from salespeople
where city = ‘London’;

Select cname
from cust
where rating = 100;

Select onum, amt, odate
from orders;

Select cname
from cust
where rating > 200;

SELECT cname
FROM cust
WHERE city = 'San Jose'
   OR rating > 200;
   
Select *
from orders
where amt > 1000;

Select sname, city
from salespeople
where comm > 0.10 and
city = 'London';

Select cname
from cust
where rating <= 100 or
city = 'Rome';

Select sname, city
from salespeople
where city in ('Barcelona','London');

Select sname, comm
from salespeople
where comm > 0.10 and comm < 0.12;

Select cname
from cust
where city is null;

Select *
from orders
where odate in (‘03-OCT-94’,’04-OCT-94’);

SELECT cname
FROM cust, orders
WHERE orders.cnum = cust.cnum
  AND orders.snum IN (
      SELECT snum
      FROM salespeople
      WHERE sname IN ('Peel', 'Motika')
  );

Select cname
from cust
where cname like 'A%' or
cname like 'B%';

Select onum
from orders
where amt != 0 or
amt is not null;

Select count(distinct snum)
from orders;

Select odate, snum, max(amt)
from orders
group by odate, snum
order by odate,snum;

Select odate, snum, max(amt)
from orders
where amt > 3000
group by odate, snum
order by odate,snum;

Select odate, amt, snum, cnum
from orders
where amt = (select max(amt)
from orders)

SELECT COUNT(*)
FROM orders
WHERE odate = '1994-10-03';

Select count(distinct city)
from cust;

Select cnum, min(amt)
from orders
group by cnum;

Select min(cname)
from cust
where cname like 'G%';

SELECT CONCAT(
    'For ',
    DATE_FORMAT(odate, '%d/%m/%y'),
    ' there are ',
    COUNT(*),
    ' Orders'
) AS Result
FROM orders
GROUP BY odate;

Select onum, snum, amt, amt * 0.12
from orders
order by snum;

Select 'For the city (' || city || '), the highest rating is : (' ||
max(rating) || ')'
from cust
group by city;

Select odate, count(onum)
from orders
group by odate
order by count(onum);

Select cname, sname
from cust, salespeople
where cust.snum = salespeople.snum;

Select onum, cname
from orders, cust
where orders.cnum = cust.cnum;

Select onum, sname, cname
from orders, cust, salespeople
where orders.cnum = cust.cnum and
orders.snum = salespeople.snum;

Select cname, sname, comm
from cust, salespeople
where comm > 0.12 and
cust.snum = salespeople.snum;

Select sname, amt * comm
from orders, cust, salespeople
where rating > 100 and
salespeople.snum = cust.snum and
salespeople.snum = orders.snum and
cust.cnum = orders.cnum

Select a.cname, b.cname,a.rating
from cust a, cust b
where a.rating = b.rating and
a.cnum != b.cnum

Select a.cname, b.cname,a.rating
from cust a, cust b
where a.rating = b.rating and
a.cnum != b.cnum and
a.cnum < b.cnum;

Select cname, sname
from salespeople, cust
where sname in ( select sname
from salespeople
where rownum <= 3)
order by cname;

Select cname
from cust
where city = ( select city
from cust, salespeople
where cust.snum = salespeople.snum and sname = 'Serres' );

Select cname
from cust
where city in ( select city
from cust, orders
where cust.cnum = orders.cnum and
orders.snum in ( select snum
from salespeople
where sname = 'Serres'));

Select cname from cust
where snum in (select snum from cust
group by snum
having count(snum) > 1);

SELECT DISTINCT a.cname
FROM cust a, cust b
WHERE a.snum = b.snum
  AND a.cnum != b.cnum;
  
  Select a.cname, b.cname,a.rating
from cust a, cust b
where a.rating = b.rating and
a.cnum != b.cnum and
a.cnum < b.cnum;

SELECT cname, sname
FROM salespeople, cust
WHERE sname IN (
    SELECT sname
    FROM (
        SELECT sname
        FROM salespeople
        LIMIT 3
    ) AS temp
)
ORDER BY cname;

SELECT cname
FROM cust
WHERE city IN (
    SELECT c.city
    FROM cust c
    JOIN salespeople s
      ON c.snum = s.snum
    WHERE s.sname = 'Serres'
);


Select cname
from cust
where city in ( select city
from cust, orders
where cust.cnum = orders.cnum and
orders.snum in ( select snum
from salespeople
where sname = 'Serres'));


Select cname from cust
where snum in (select snum from cust
group by snum
having count(snum) > 1);

SELECT DISTINCT a.cname
FROM cust a, cust b
WHERE a.snum = b.snum
  AND a.cnum <> b.cnum;
  
  Select a.sname, b.sname
from salespeople a, salespeople b
where a.snum > b.snum and
a.city = b.city;

Select c.cname, a.onum, b.onum
from orders a, orders b, cust c
where a.cnum = b.cnum and
a.onum > b.onum and
c.cnum = a.cnum;

Select cname, city
from cust
where rating = (select rating
from cust

where cname = 'Hoffman')
and cname != 'Hoffman';

Select Onum
from orders
where snum = ( select snum
from salespeople
where sname = 'Motika');

Select onum, sname, cname, amt
from orders a, salespeople b, cust c
where a.snum = b.snum and
a.cnum = c.cnum and
a.snum = ( select snum
from orders
where cnum = ( select cnum
from cust
where cname = 'Hoffman'));

SELECT *
FROM orders
WHERE amt > (
    SELECT AVG(amt)
    FROM orders
    WHERE odate = '1994-10-03'
);

Select snum, cnum
from orders
where cnum in (select cnum
from cust

where city = 'London');

Select comm
from salespeople
where snum in (select snum
from cust
where city = 'London');

Select cnum, cname from cust
where cnum > ( select snum+1000
from salespeople
where sname = 'Serres');

Select cnum, rating
from cust
where rating > ( select avg(rating)
from cust
where city = 'San Jose');