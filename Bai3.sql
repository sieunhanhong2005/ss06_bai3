CREATE DATABASE Bai3;
USE BAI3;
CREATE TABLE DRIVERS (
	driver_id int primary key auto_increment,
    driver_name varchar(100),
    driver_status varchar(20) ,
    driver_trust_score int,
    driver_distance decimal(10,2)
);
INSERT INTO DRIVERS (driver_name, driver_status, driver_trust_score, driver_distance)
VALUES 
('Tài xế A', 'AVAILABLE', 85, 1.5),
('Tài xế B', 'AVAILABLE', 95, 1.5),
('Tài xế C', 'AVAILABLE', 90, 0.8),
('Tài xế D', 'BUSY', 99, 0.5),     
('Tài xế E', 'AVAILABLE', 75, 1.2);
SELECT 
	driver_id,
    driver_name,
    driver_trust_score,
    driver_distance
FROM DRIVERS
WHERE driver_status = 'AVAILABLE'
	AND driver_trust_score >= 80
ORDER BY 
	driver_distance ASC,
    driver_trust_score DESC;