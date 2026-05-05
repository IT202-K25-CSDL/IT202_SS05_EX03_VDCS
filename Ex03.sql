CREATE DATABASE IF NOT EXISTS DriverMatching;
USE DriverMatching;

CREATE TABLE Drivers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    driver_name VARCHAR(100) NOT NULL,
    status ENUM('AVAILABLE', 'BUSY', 'LOCKED') NOT NULL,
    trust_score INT NOT NULL,
    distance_km DECIMAL(4,1) NOT NULL
);

INSERT INTO Drivers (driver_name, status, trust_score, distance_km) VALUES
('Nguyen Van A',  'AVAILABLE', 95,  1.2),
('Tran Thi B',    'AVAILABLE', 88,  1.5),
('Le Van C',      'BUSY',      92,  0.8),
('Pham Thi D',    'AVAILABLE', 75,  2.0),
('Hoang Van E',   'LOCKED',    85,  1.0),
('Vo Thi F',      'AVAILABLE', 82,  1.5),
('Dang Van G',    'AVAILABLE', 91,  3.2),
('Bui Thi H',     'AVAILABLE', 55,  0.5),
('Do Van I',      'AVAILABLE', 80,  2.7),
('Ngo Thi K',     'BUSY',      97,  1.1),
('Ly Van L',      'AVAILABLE', 100, 0.9),
('Phan Thi M',    'LOCKED',    78,  1.3),
('Trinh Van N',   'AVAILABLE', 79,  4.0),
('Ha Thi O',      'AVAILABLE', 83,  1.5);


-- BUOC 1: Xem toan bo tai xe trong he thong
SELECT id, driver_name, status, trust_score, distance_km
FROM Drivers
ORDER BY id;


-- BUOC 2: Query chinh - loc tai xe hop le va sap xep uu tien
-- Dieu kien: AVAILABLE + trust_score >= 80
-- Sap xep: distance_km gan nhat len dau, neu bang nhau thi trust_score cao hon len tren
SELECT id, driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= 80
ORDER BY distance_km ASC, trust_score DESC;


-- BUOC 3: Bay du lieu - admin nhap min_trust_score la so am (-10)
-- Ket qua: dieu kien trust_score >= -10 luon dung voi moi tai xe
-- => Tai xe trust_score thap (55, 75) cung lot qua, he thong gan don cho tai xe khong dang tin
SELECT id, driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= -10
ORDER BY distance_km ASC, trust_score DESC;

-- input : order_id, min_trust_score (lay tu cau hinh he thong)
-- output  : danh sach tai xe hop le, sap xep theo distance_km ASC, trust_score DESC

-- GREATEST/LEAST lam lop bao ve thu hai
SELECT id, driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= GREATEST(0, LEAST(100, 80))
ORDER BY distance_km ASC, trust_score DESC;