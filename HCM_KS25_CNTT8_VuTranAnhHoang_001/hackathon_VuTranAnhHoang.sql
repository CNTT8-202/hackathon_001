CREATE database hackathon;
USE hackathon;

DROP TABLE Creator;
DROP TABLE Studio;
DROP TABLE LiveSession;
DROP TABLE Payment;

-- tạo bảng Creator 
CREATE TABLE Creator(
	creator_id VARCHAR(5) PRIMARY KEY,
    creator_name VARCHAR(100) NOT NULL,
    creator_email VARCHAR(100) NOT NULL UNIQUE,
    creator_phone VARCHAR(15) NOT NULL UNIQUE, 
    creator_platform VARCHAR(50) NOT NULL
);

-- tạo bảng Studio
CREATE TABLE Studio (
	studio_id VARCHAR (5) PRIMARY KEY,
    studio_name VARCHAR(100) NOT NULL,
    studio_locatiON VARCHAR(100) NOT NULL,
    hourly_price DECIMAL(10,2) NOT NULL,
    studio_status VARCHAR(20) NOT NULL
);

-- tạo bảng LiveSessiON
CREATE TABLE LiveSession (
	session_id INT PRIMARY KEY AUTO_INCREMENT,
    creator_id VARCHAR(5) NOT NULL,
    studio_id VARCHAR (5) NOT NULL,
    session_DATE DATE NOT NULL,
    duration_hours INT NOT NULL,
    
    CONSTRAINT FOREIGN KEY (creator_id) REFERENCES Creator(creator_id),
    CONSTRAINT FOREIGN KEY (studio_id) REFERENCES Studio(studio_id)
);

-- tạo bảng Payment
CREATE TABLE Payment (
	payment_id INT PRIMARY KEY AUTO_INCREMENT,
    session_id INT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_amount DECIMAL(10,2) NOT NULL,
    payment_DATE DATE NOT NULL,
    
    CONSTRAINT FOREIGN KEY (session_id) REFERENCES LiveSession(session_id)
);

-- thêm dữ liệu vào các bảng
INSERT INTO Creator VALUE 
('CR01', 'Nguyen Van A', 'a@live.com', '0901111111', 'Tik tok'),
('CR02', 'Tran Thi B', 'b@live.com', '0902222222', 'Youtube'),
('CR03', 'Le Minh C', 'c@live.com', '0903333333', 'Facebook'),
('CR04', 'Pham Thi D', 'd@live.com', '0904444444', 'Tik tok'),
('CR05', 'Vu Hoang E', 'e@live.com', '0905555555', 'Shopee live');

INSERT INTO Studio VALUE 
('ST01', 'Studio A', 'Ha Noi', 20, 'Available'),
('ST02', 'Studio B', 'HCM', 25, 'Available'),
('ST03', 'Studio C', 'Danang', 30, 'Booked'),
('ST04', 'Studio D', 'Ha Noi', 22, 'Available'),
('ST05', 'Studio E', 'Can Tho', 18, 'Maintenance');
-- 
INSERT INTO LiveSessiON VALUE 
(1,'CR01','ST01','2025-05-01',3),
(2,'CR02','ST02','2025-05-02',4),
(3,'CR03','ST03','2025-05-03',2),
(4,'CR01','ST04','2025-05-04',5),
(5,'CR05','ST02','2025-05-05',1);

INSERT INTO Payment VALUE 
(1, 1, 'Cash', 60, '2025-05-01'),
(2, 2, 'Credit Card', 100, '2025-05-02'),
(3, 3, 'Bank Transfer', 60, '2025-05-03'),
(4, 4, 'Credit Card', 110, '2025-05-04'),
(5, 5, 'Cash', 25, '2025-05-05');

-- cập nhật
UPDATE Creator 
SET creator_platform = 'Youtube' 
WHERE creator_id = 'CR03';

UPDATE Studio 
SET studio_status = 'Available' 
WHERE studio_id = 'ST05'; 
 
UPDATE Studio 
SET hourly_price = hourly_price * 0.9  
WHERE studio_id = 'ST05';  

DELETE FROM Payment 
WHERE payment_method = 'Cash' 
AND payment_DATE < '2025-05-03';

-- =============== --
-- TRUY VẤN CƠ BẢN --
-- =============== --

-- câu 6
SELECT * FROM Studio 
WHERE studio_status = 'Available' 
AND hourly_price > 20;

-- câu 7
SELECT creator_name, creator_phone 
FROM Creator 
WHERE creator_platform = 'Tik tok';

-- câu 8
SELECT studio_id, studio_name, hourly_price 
FROM Studio 
ORDER BY hourly_price DESC;

-- câu 9
SELECT * 
FROM Payment 
WHERE payment_method = 'Credit Card' 
LIMIT 3 OFFSET 0;

-- câu 10
SELECT creator_id, creator_name 
FROM Creator 
LIMIT 2 OFFSET 2;

-- ================= --
-- TRUY VẤN NÂNG CAO --
-- ================= --

-- CÂU 1 --
SELECT lv.session_id, c.creator_name, s.studio_name, lv.duration_hours, p.payment_amount
FROM Creator c 
INNER JOIN LiveSession lv ON (c.creator_id = lv.creator_id)
INNER JOIN Payment p ON (p.session_id = lv.session_id)
INNER JOIN Studio s ON (s.studio_id = lv.studio_id);

-- CÂU 2 --
SELECT s.studio_name,
	CASE 
		WHEN count(lv.studio_id) = 0 THEN 0
        WHEN count(lv.studio_id) > 0 THEN count(lv.studio_id)
    END AS 'so_lan_thue'
FROM Studio s 
LEFT JOIN LiveSession lv ON (s.studio_id = lv.studio_id)
GROUP BY studio_name;

-- CÂU 3 --
SELECT p.payment_method, sum(payment_amount) 
FROM Payment p 
GROUP BY p.payment_method;

-- CÂU 4 --
SELECT c.creator_name, count(lv.creator_id) AS 'so_session'
FROM Creator c 
INNER JOIN LiveSession lv ON (c.creator_id = lv.creator_id) 
GROUP BY c.creator_name 
HAVING count(lv.creator_id) >=2;

-- CÂU 5 --
SELECT s.studio_name, sum(s.hourly_price)
FROM Studio s
GROUP BY s.studio_name
HAVING sum(s.hourly_price) > (SELECT avg(s1.hourly_price) FROM Studio s1);

-- CÂU 6 --
SELECT c.creator_name, c.creator_email 
FROM Creator c 
INNER JOIN LiveSession lv ON (c.creator_id = lv.creator_id)
WHERE lv.studio_id = 'ST02'; 

-- CÂU 7 --
SELECT lv.session_id, c.creator_name, s.studio_name, p.payment_method, p.payment_amount
FROM Creator c 
INNER JOIN LiveSession lv ON (c.creator_id = lv.creator_id)
INNER JOIN Payment p ON (p.session_id = lv.session_id)
INNER JOIN Studio s ON (s.studio_id = lv.studio_id);