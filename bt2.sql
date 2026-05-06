
CREATE DATABASE Session10_2;
USE Session10_2;
CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(15),
    Age INT
);

DELIMITER $$

CREATE PROCEDURE InsertPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age)
        VALUES (
            CONCAT('Patient_', i),
            CONCAT('09', LPAD(i, 8, '0')),
            FLOOR(RAND() * 80) + 1
        );
        SET i = i + 1;
    END WHILE;
END $$

DELIMITER ;

CALL InsertPatients();
EXPLAIN SELECT * FROM Patients WHERE Phone = '0900000001';

CREATE INDEX idx_phone ON Patients(Phone);
EXPLAIN SELECT * FROM Patients WHERE Phone = '0900000001';
/*
→ Nhanh hơn khi ko có index
→ Chậm hơn (do cập nhật index)

Nhận xét
Index giúp tăng tốc truy vấn cực mạnh (từ vài giây → mili giây)
Nhưng làm giảm hiệu năng ghi dữ liệu
Phù hợp cho hệ thống:
 Tìm kiếm nhiều (tra cứu bệnh nhân)
Không phù hợp nếu chỉ ghi liên tục )*/