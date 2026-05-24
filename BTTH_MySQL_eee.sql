CREATE DATABASE IF NOT EXISTS sql_bttth;
USE sql_bttth;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

CREATE TABLE IF NOT EXISTS architect (
  id INT(11) NOT NULL AUTO_INCREMENT,
  name VARCHAR(255) DEFAULT NULL,
  birthday INT(4) DEFAULT NULL,
  sex TINYINT(1) DEFAULT '0',
  place VARCHAR(255) DEFAULT NULL,
  address VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=6;

INSERT INTO architect (id, name, birthday, sex, place, address) VALUES
(1, 'pham duc long', 1960, 1, 'da nang', '12 ly thuong kiet'),
(2, 'tran thi mai', 1972, 0, 'ha noi', '45 nguyen hue'),
(3, 'nguyen hoang anh', 1980, 1, 'hai phong', '22 le loi'),
(4, 'vo minh tam', 1975, 1, 'can tho', '78 tran phu'),
(5, 'le ngoc han', 1985, 0, 'tp hcm', '90 nguyen trai');

CREATE TABLE IF NOT EXISTS contractor (
  id INT(11) NOT NULL AUTO_INCREMENT,
  name VARCHAR(255) DEFAULT NULL,
  phone VARCHAR(45) DEFAULT NULL,
  address VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=5;

INSERT INTO contractor (id, name, phone, address) VALUES
(1, 'cong ty an phat', '0912345678', '10 le duan'),
(2, 'xay dung minh quan', '0988777666', '25 tran hung dao'),
(3, 'thanh cong group', '0977555333', '18 pham van dong'),
(4, 'viet phat build', NULL, '88 cach mang thang 8');

CREATE TABLE IF NOT EXISTS host (
  id INT(11) NOT NULL AUTO_INCREMENT,
  name VARCHAR(255) DEFAULT NULL,
  address VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=6;

INSERT INTO host (id, name, address) VALUES
(1, 'so giao thong', '12 hai ba trung'),
(2, 'dai hoc bach khoa', '268 ly thuong kiet'),
(3, 'tap doan vina', '99 nguyen van cu'),
(4, 'benh vien trung uong', '15 le loi'),
(5, 'so giao duc', '50 tran hung dao');

CREATE TABLE IF NOT EXISTS worker (
  id INT(11) NOT NULL AUTO_INCREMENT,
  name VARCHAR(45) DEFAULT NULL,
  birthday INT(4) DEFAULT NULL,
  year INT(4) DEFAULT NULL,
  skill VARCHAR(45) DEFAULT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=8;

INSERT INTO worker (id, name, birthday, year, skill) VALUES
(1, 'pham van a', 1970, 1988, 'han'),
(2, 'tran van b', 1965, 1980, 'dien'),
(3, 'le van c', 1982, 2005, 'moc'),
(4, 'vo thi d', 1978, 1996, 'son'),
(5, 'nguyen van e', 1950, 1965, 'dien'),
(6, 'pham thi f', 1968, 1986, 'han'),
(7, 'do van g', 1975, 1998, 'xay');

CREATE TABLE IF NOT EXISTS building (
  id INT(11) NOT NULL AUTO_INCREMENT,
  name VARCHAR(255) DEFAULT NULL,
  address VARCHAR(255) DEFAULT NULL,
  city VARCHAR(255) DEFAULT NULL,
  cost FLOAT DEFAULT NULL,
  start DATE DEFAULT NULL,
  host_id INT(11) NOT NULL,
  contractor_id INT(11) NOT NULL,
  PRIMARY KEY (id),

  CONSTRAINT fk_building_host
    FOREIGN KEY (host_id)
    REFERENCES host(id),

  CONSTRAINT fk_building_contractor
    FOREIGN KEY (contractor_id)
    REFERENCES contractor(id)

) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=6;

INSERT INTO building (id, name, address, city, cost, start, host_id, contractor_id) VALUES
(1, 'toa nha alpha', '15 nguyen hue', 'ha noi', 500, '2020-05-12', 1, 1),
(2, 'truong hoc sunrise', '22 le loi', 'da nang', 300, '2021-03-15', 2, 2),
(3, 'benh vien city', '88 tran phu', 'tp hcm', 1200, '2019-09-10', 4, 3),
(4, 'khu do thi green', '50 nguyen trai', 'can tho', 800, '2022-01-08', 3, 1),
(5, 'nha van hoa', '70 hung vuong', 'hai phong', 300, '2021-06-20', 5, 4);

CREATE TABLE IF NOT EXISTS design (
  building_id INT(11) NOT NULL,
  architect_id INT(11) NOT NULL,
  benefit FLOAT DEFAULT NULL,

  PRIMARY KEY (building_id, architect_id),

  CONSTRAINT fk_design_building
    FOREIGN KEY (building_id)
    REFERENCES building(id),

  CONSTRAINT fk_design_architect
    FOREIGN KEY (architect_id)
    REFERENCES architect(id)

) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO design (building_id, architect_id, benefit) VALUES
(1, 1, 20),
(1, 2, 10),
(2, 3, 15),
(3, 4, 25),
(4, 5, 30),
(5, 2, 18);

CREATE TABLE IF NOT EXISTS work (
  building_id INT(11) NOT NULL,
  worker_id INT(11) NOT NULL,
  date DATE DEFAULT NULL,
  total INT(4) DEFAULT NULL,

  PRIMARY KEY (building_id, worker_id),

  CONSTRAINT fk_work_building
    FOREIGN KEY (building_id)
    REFERENCES building(id),

  CONSTRAINT fk_work_worker
    FOREIGN KEY (worker_id)
    REFERENCES worker(id)

) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO work (building_id, worker_id, date, total) VALUES
(1, 1, '2020-06-01', 10),
(1, 2, '2020-06-05', 7),
(2, 3, '2021-03-20', 15),
(3, 4, '2019-10-01', 20),
(4, 5, '2022-02-10', 12),
(5, 6, '2021-07-01', 9);

SELECT *
FROM architect;

SELECT name, sex
FROM architect;

SELECT DISTINCT birthday
FROM architect;

SELECT name, birthday
FROM architect
ORDER BY birthday ASC;

SELECT name, birthday
FROM architect
ORDER BY birthday DESC;

SELECT *
FROM building
ORDER BY cost ASC, city ASC;

SELECT *
FROM architect
WHERE name = 'pham duc long';

SELECT name, birthday
FROM worker
WHERE skill = 'han'
OR skill = 'dien';

SELECT name
FROM worker
WHERE (skill = 'han' OR skill = 'dien')
AND birthday > 1960;

SELECT *
FROM worker
WHERE birthday + 20 > year;

SELECT *
FROM worker
WHERE birthday = 1970
OR birthday = 1965
OR birthday = 1950;

SELECT *
FROM worker
WHERE birthday IN (1970, 1965, 1950);

SELECT *
FROM building
WHERE cost >= 300
AND cost <= 800;

SELECT *
FROM building
WHERE cost BETWEEN 300 AND 800;

SELECT *
FROM architect
WHERE name LIKE 'nguyen%';

SELECT *
FROM architect
WHERE name LIKE '% hoang %';

SELECT *
FROM architect
WHERE name LIKE 'le_';

SELECT *
FROM contractor
WHERE phone IS NULL;