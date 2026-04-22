USE `session07`;
-- DÙNG Scalar Subquery SẼ LÀM CHO DỄ HƠN CŨNG NHƯ 
-- KHÔNG THỂ IN RA ĐƯỢC NẾU DÙNG GROUP BY HOẶC AVG()
-- NÊN DÙNG SELECT LỒNG Ở SELECT ĐỂ CÓ THỂ TÍNH ĐƯỢC MỨC CHÊNH LỆCH
CREATE TABLE `COURSES`(
	`Course_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Price` BIGINT,
    `Title` VARCHAR(256) NOT NULL
);

INSERT INTO `COURSES` (`Title`, `Price`)
VALUES
('SQL Cơ Bản', 400000),
('SQL Nâng Cao', 800000),
('Python Cơ Bản', 300000),
('Python Nâng Cao', 900000),
('Data Analyst', 700000),
('Machine Learning', 1200000),
('Deep Learning', 1500000),
('Excel cho dân văn phòng', 200000),
('Power BI', 600000),
('Data Engineering', 1100000);


SELECT `Title` ,`Price`,
		ROUND(`Price` - (
        SELECT AVG(`Price`) FROM `courses`
        )) AS `Price_Difference`
FROM `courses`;
