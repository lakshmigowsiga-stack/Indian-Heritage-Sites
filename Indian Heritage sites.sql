-- DATABASE CREATION --
CREATE DATABASE heritagedb;
USE heritagedb;

-- TABLE CREATION --
CREATE TABLE states(
state_id INT PRIMARY KEY,
state_name VARCHAR(30) NOT NULL,
region VARCHAR(10) NOT NULL
);

CREATE TABLE site_categories(
category_id INT PRIMARY KEY,
category_name VARCHAR(30) NOT NULL
);

CREATE TABLE heritage_site(
site_id INT PRIMARY KEY,
site_name VARCHAR(100) NOT NULL,
state_id INT NOT NULL,
category_id INT NOT NULL,
established_year INT,
unesco_heritage_site VARCHAR(5),
FOREIGN KEY (state_id) REFERENCES states(state_id),
FOREIGN KEY (category_id) REFERENCES site_categories(category_id)
);

-- INSERT VALUES --
INSERT INTO states VALUES
(1,'Tamilnadu','South'),
(2,'Rajasthan','West'),
(3,'Maharastra','WEST'),
(4,'Karnataka','South'),
(5,'Uttar Pradesh','North'),
(6,'Delhi','North'),
(7,'Madhya Pradhesh','Central'),
(8,'Odisha','East'),
(9,'Gujarat','West'),
(10,'Bihar','East');

INSERT INTO site_categories VALUES
(1,'Temple'),
(2,'Fort'),
(3,'Monument'),
(4,'Cave'),
(5,'Archeological Site');

INSERT INTO heritage_site
(site_id, site_name, state_id, category_id,established_year,unesco_heritage_site)
VALUES
(1,'Brihadiswara temple',1,1,1010,'Yes'),
(2,'Mahapalipuram',1,3,700,'Yes'),
(3,'Airavateswara temple',1,1,1150,'Yes'),
(4,'Amer fort',2,2,1592,'Yes'),
(5,'Chittorgh fort',2,2,700,'Yes'),
(6,'Jantar mantar jaipur',2,3,1734,'Yes'),
(7,'Ajanta caves',3,4,200,'Yes'),
(8,'Ellora caves',3,4,600,'Yes'),
(9,'Chatrapathi sivaji terminus',3,3,1887,'Yes'),
(10,'Hampi monuments',4,5,1336,'Yes'),
(11,'Pattadakal monuments',4,1,700,'Yes'),
(12,'Mysore palace',4,3,1912,'No'),
(13,'Taj mahal',5,3,1632,'Yes'),
(14,'Agra fort',5,2,1565,'Yes'),
(15,'Sarnath archelogical sites',5,5,250,'Yes'),
(16,'Qutub minar',6,3,1199,'Yes'),
(17,'Red fort',6,2,1639,'Yes'),
(18,'Humayuns tomb',6,3,1569,'Yes'),
(19,'Khajuraho monuments',7,1,950,'Yes'),
(20,'Sanchi monuments',7,5,300,'Yes'),
(21,'Bhimbetka rock shelters',7,4,10000,'Yes'),
(22,'Suntemple konark',8,1,1250,'Yes'),
(23,'Udayagiri caves',8,4,375,'No'),
(24,'Dahuli shanti stupa',8,3,1972,'N0'),
(25,'Rani-ki-va',9,3,1063,'Yes'),
(26,'Dholavira',9,5,2500,'Yes'),
(27,'Suntemple modhera',9,1,1026,'No'),
(28,'Nalandha university',10,5,450,'Yes'),
(29,'Mahabodhi temple',10,1,250,'Yes'),
(30,'Barbar caves',10,4,250,'No');

-- STATEMENTS TO CHECK DATABASE --
SELECT * FROM heritage_site;
SELECT * FROM site_categories ;
SELECT * FROM states;

-- UNESCO STATUS CHECK --
SELECT site_name,unesco_heritage_site,established_year FROM heritage_site;

-- SITE FROM TAMILNADU --
SELECT site_name Tamilnadu_sites FROM heritage_site
WHERE state_id=1;

-- TOTAL NUMBER OF HERITAGE SITES --
SELECT count(site_name) Total_site_count FROM heritage_site;

-- UNESCO HERITAGE SITE --
SELECT count(*) UNESCO_Sites, unesco_heritage_site FROM heritage_site
WHERE unesco_heritage_site='Yes';

-- SITES FROM TEMPLES --
SELECT site_name Sites_from_temple 
FROM heritage_site
WHERE category_id=1;

-- SORING SITES --
SELECT site_id, site_name FROM heritage_site
ORDER BY site_name;

-- OLD AGE SITES --
SELECT site_name,established_year 
FROM heritage_site 
WHERE established_year<1000;

-- NEW AGE SITES-- 
SELECT site_name,established_year 
FROM heritage_site 
WHERE established_year>1000;

-- NUMBER OF STATES --
SELECT Count(*) Total_states FROM states;

-- AVERAGE ESTABLISHING YEAR --
SELECT avg(established_year) FROM heritage_site;
use heritagedb;
-- NUMBER OF SITES IN EACH STATE --
SELECT state_id,count(*) total_sites
FROM heritage_site
GROUP BY state_id; 

-- NUMBER OF UNESCO SITE IN EACH STATE--
SELECT state_id,count(*) unesco_sites
FROM heritage_site
WHERE unesco_heritage_site ="Yes"
GROUP BY state_id;

-- JOIN SITE AND STATE --
SELECT h.site_name,s.state_name
FROM heritage_site h
INNER JOIN states s 
ON h.state_id=s.state_id;

-- JOIN SITE AND CATEGORY --
SELECT h.site_name,s.category_name
FROM heritage_site h
INNER JOIN site_categories s
ON h.category_id=s.category_id;

-- JOIN THREE TABLES TO SEE ALL DATA TOGETHER --
SELECT h.site_name,c.category_name,s.state_name,h.established_year,h.unesco_heritage_site,s.region
FROM  heritage_site h
INNER JOIN site_categories c
ON h.category_id=c.category_id
INNER JOIN states s 
ON h.state_id=s.state_id;

-- FORTS IN RAJASTAN --
select*from site_categories;
use heritagedb;
SELECT h.site_name,c.category_name,s.state_name
FROM heritage_site h
INNER JOIN site_categories c
ON h.category_id=c.category_id 
INNER JOIN states s 
ON h.state_id=s.state_id
WHERE s.state_name="Rajasthan" AND c.category_name="Fort";

-- CAVES IN MAHARASTRA --
 
SELECT h.site_name,c.category_name,s.state_name
FROM heritage_site h
INNER JOIN site_categories c
ON h.category_id=c.category_id 
INNER JOIN states s 
ON h.state_id=s.state_id
WHERE s.state_name="Maharastra" AND c.category_name="Cave";

-- HERITAGE SITE IN EACH STATE --
SELECT count(*) total_sites,s.state_name
FROM heritage_site h
INNER JOIN states s
ON h.state_id=s.state_id
GROUP BY s.state_name;

-- CATEGORIES IN EACH STATE --
SELECT count(*)total_category,s.state_name
FROM heritage_site h
INNER JOIN site_categories c
ON h.category_id=c.category_id
INNER JOIN states s
ON h.state_id=s.state_id
GROUP BY s.state_name;

-- STATE WITH MORE THAN 2 HERITAGE SITE --
SELECT count(h.site_name) total_sites,s.state_name
FROM heritage_site h
LEFT JOIN states s 
ON h.state_id=s.state_id
GROUP BY s.state_name
HAVING count(h.site_name)>2;

-- CLASSIFICCATION OF SITES BASED ON TIME PERIOD --
select*from heritage_site;
SELECT site_name established_year,
CASE
WHEN established_year <500 THEN "Old_age"
WHEN established_year<1500 THEN "Medieval_age"
WHEN established_year >1500 THEN "Modern_age"
END AS site_age
FROM heritage_site;

-- UNESCO STATUS --
SELECT site_name,unesco_heritage_site,
CASE
WHEN unesco_heritage_site="Yes" THEN "Approved"
WHEN unesco_heritage_site="No" THEN "Others"
END AS unesco_status
FROM heritage_site;
use heritagedb;
-- OLDEST HERITAGE SITE --
SELECT site_name,established_year
FROM heritage_site
WHERE established_year=(SELECT min(established_year)  from heritage_site );

-- SITE ESTABLISHED BEFORE AVERAGE ESTABLISHMENT YEAR --
SELECT site_name,established_year
FROM heritage_site
WHERE established_year < (SELECT avg(established_year) FROM heritage_site );

-- STATE WITH HIGHEST NUMBER OF HERITAGE SITE--
use heritagedb;
SELECT  count( h.unesco_heritage_site) AS highest_site,s.state_name
FROM heritage_site h
LEFT JOIN states s
ON h.state_id=s.state_id
GROUP BY state_name
ORDER BY highest_site DESC LIMIT 1;

-- MOST COMMON HERITAGE CATEGORY --
SELECT c.category_name,COUNT(*) AS total_sites
FROM heritage_site h
INNER JOIN site_categories c
ON h.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_sites DESC;

-- PERCENTAGE OF HERITAGE SITE ARE UNESCO SITE --
SELECT unesco_heritage_site,COUNT(*) AS site_count,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM heritage_site),2) AS percentage
FROM heritage_site
GROUP BY unesco_heritage_site;

-- STATE HAS HIGHEST UNESCO APPROVED SITE --
SELECT count(*) AS unesco_count,s.state_name
FROM heritage_site h
LEFT JOIN states s
ON h.state_id=s.state_id
WHERE unesco_heritage_site = "Yes"
GROUP BY s.state_name
ORDER BY unesco_count DESC;

-- OLDEST HERITAGE SIT --
SELECT site_name,min(established_year) AS oldest_site
FROM heritage_site
GROUP BY site_name
ORDER BY oldest_site ASC LIMIT 5;

-- MODERN HERITAGE SITE --
SELECT site_name,max(established_year) AS modern_site
FROM heritage_site
GROUP BY site_name
ORDER BY modern_site DESC LIMIT 5;

