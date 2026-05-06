use ss10;
CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

INSERT INTO Records_North VALUES (1, 'Nguyen Van A', 'Flu', '2026-04-28');
INSERT INTO Records_South VALUES (1, 'Le Thi B', 'Cold', '2026-04-28');

CREATE OR REPLACE VIEW National_Record_View AS
SELECT *, 'North' AS Branch_Name 
FROM Records_North
UNION ALL

SELECT *, 'South' AS Branch_Name 
FROM Records_South;
-- khi su dung union all, se gom cac cot lai ma k kiem tra gia tri cua no
SELECT * FROM National_Record_View;
-- Nếu sử dụng lệnh UNION  hệ thống có thể sẽ tự động xóa đi một dòng nếu các cột dữ liệu khác cũng vô tình giống nhau, dẫn đến sai sót trong báo cáo.